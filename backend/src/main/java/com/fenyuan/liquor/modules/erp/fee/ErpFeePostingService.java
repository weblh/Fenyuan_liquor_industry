package com.fenyuan.liquor.modules.erp.fee;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLine;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLineMapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBillMapper;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import com.fenyuan.liquor.modules.erp.stock.ErpStockBalance;
import com.fenyuan.liquor.modules.erp.stock.ErpStockBalanceMapper;
import com.fenyuan.liquor.modules.erp.stock.ErpStockLedger;
import com.fenyuan.liquor.modules.erp.stock.ErpStockLedgerMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;

/**
 * 购销费用 / 采购费用分配：过账时按上游采购单行金额权重分摊到库存成本（qty 不变，amount+）。
 */
@Service
@RequiredArgsConstructor
public class ErpFeePostingService {

    private final ErpBillMapper billMapper;
    private final ErpBillLineMapper lineMapper;
    private final ErpStockLedgerMapper ledgerMapper;
    private final ErpStockBalanceMapper balanceMapper;

    public boolean isFeeBill(String billType) {
        return ErpBillTypes.TRADE_FEE.equals(billType) || ErpBillTypes.PUR_FEE_ALLOC.equals(billType);
    }

    @Transactional(rollbackFor = Exception.class)
    public void postFee(ErpBill feeBill) {
        if (feeBill == null || !isFeeBill(feeBill.getBillType())) {
            return;
        }
        Long posted = ledgerMapper.selectCount(new LambdaQueryWrapper<ErpStockLedger>()
                .eq(ErpStockLedger::getBillId, feeBill.getId())
                .eq(ErpStockLedger::getStatus, "POSTED"));
        if (posted != null && posted > 0) {
            return;
        }
        BigDecimal fee = feeBill.getTotalAmount() == null ? BigDecimal.ZERO : feeBill.getTotalAmount();
        if (fee.compareTo(BigDecimal.ZERO) == 0) {
            return;
        }
        ErpBill target = resolveTargetPurchase(feeBill);
        List<ErpBillLine> lines;
        String whName;
        Long whId;
        if (target != null) {
            lines = lineMapper.selectList(new LambdaQueryWrapper<ErpBillLine>()
                    .eq(ErpBillLine::getBillId, target.getId())
                    .orderByAsc(ErpBillLine::getLineNo));
            whName = StringUtils.hasText(target.getWarehouseName()) ? target.getWarehouseName() : "未指定仓";
            whId = target.getWarehouseId();
        } else {
            lines = lineMapper.selectList(new LambdaQueryWrapper<ErpBillLine>()
                    .eq(ErpBillLine::getBillId, feeBill.getId())
                    .orderByAsc(ErpBillLine::getLineNo));
            whName = StringUtils.hasText(feeBill.getWarehouseName()) ? feeBill.getWarehouseName() : "未指定仓";
            whId = feeBill.getWarehouseId();
        }
        if (lines == null || lines.isEmpty()) {
            return;
        }
        BigDecimal base = BigDecimal.ZERO;
        for (ErpBillLine line : lines) {
            base = base.add(nz(line.getAmount()));
        }
        String acct = StringUtils.hasText(feeBill.getAccountSetName())
                ? feeBill.getAccountSetName() : ErpAccountDefaults.ACCOUNT_SET_NAME;
        BigDecimal allocated = BigDecimal.ZERO;
        for (int i = 0; i < lines.size(); i++) {
            ErpBillLine line = lines.get(i);
            if (!StringUtils.hasText(line.getProductName())) {
                continue;
            }
            BigDecimal share;
            if (i == lines.size() - 1) {
                share = fee.subtract(allocated);
            } else if (base.compareTo(BigDecimal.ZERO) > 0) {
                share = fee.multiply(nz(line.getAmount())).divide(base, 2, RoundingMode.HALF_UP);
                allocated = allocated.add(share);
            } else {
                share = fee.divide(BigDecimal.valueOf(lines.size()), 2, RoundingMode.HALF_UP);
                allocated = allocated.add(share);
            }
            if (share.compareTo(BigDecimal.ZERO) == 0) {
                continue;
            }
            ErpStockLedger ledger = new ErpStockLedger();
            ledger.setBillId(feeBill.getId());
            ledger.setBillNo(feeBill.getBillNo());
            ledger.setBillType(feeBill.getBillType());
            ledger.setBillLineId(line.getId());
            ledger.setBillDate(feeBill.getBillDate());
            ledger.setPartnerId(feeBill.getPartnerId());
            ledger.setPartnerName(feeBill.getPartnerName());
            ledger.setProductId(line.getProductId());
            ledger.setProductName(line.getProductName());
            ledger.setWarehouseId(line.getWarehouseId() != null ? line.getWarehouseId() : whId);
            ledger.setWarehouseName(StringUtils.hasText(line.getWarehouseName()) ? line.getWarehouseName() : whName);
            ledger.setQtyDelta(BigDecimal.ZERO);
            ledger.setAmountDelta(share);
            ledger.setDirection("IN");
            ledger.setStatus("POSTED");
            ledger.setAccountSetName(acct);
            ledgerMapper.insert(ledger);
            bumpAmountOnly(line.getProductId(), line.getProductName(),
                    ledger.getWarehouseId(), ledger.getWarehouseName(), share, acct);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void voidFee(ErpBill feeBill) {
        if (feeBill == null || feeBill.getId() == null || !isFeeBill(feeBill.getBillType())) {
            return;
        }
        List<ErpStockLedger> ledgers = ledgerMapper.selectList(new LambdaQueryWrapper<ErpStockLedger>()
                .eq(ErpStockLedger::getBillId, feeBill.getId())
                .eq(ErpStockLedger::getStatus, "POSTED"));
        for (ErpStockLedger ledger : ledgers) {
            bumpAmountOnly(ledger.getProductId(), ledger.getProductName(),
                    ledger.getWarehouseId(), ledger.getWarehouseName(),
                    nz(ledger.getAmountDelta()).negate(), ledger.getAccountSetName());
            ErpStockLedger patch = new ErpStockLedger();
            patch.setId(ledger.getId());
            patch.setStatus("VOID");
            ledgerMapper.updateById(patch);
        }
    }

    private ErpBill resolveTargetPurchase(ErpBill feeBill) {
        if (!StringUtils.hasText(feeBill.getRefBillNo())) {
            return null;
        }
        LambdaQueryWrapper<ErpBill> q = new LambdaQueryWrapper<ErpBill>()
                .eq(ErpBill::getBillNo, feeBill.getRefBillNo().trim());
        if (StringUtils.hasText(feeBill.getRefBillType())) {
            q.eq(ErpBill::getBillType, feeBill.getRefBillType());
        } else {
            q.in(ErpBill::getBillType, ErpBillTypes.PUR_BILL, ErpBillTypes.PUR_EST_IN);
        }
        q.last("LIMIT 1");
        return billMapper.selectOne(q);
    }

    private void bumpAmountOnly(Long productId, String productName, Long warehouseId, String warehouseName,
                                BigDecimal amountDelta, String accountSetName) {
        String acct = StringUtils.hasText(accountSetName) ? accountSetName : ErpAccountDefaults.ACCOUNT_SET_NAME;
        String wh = StringUtils.hasText(warehouseName) ? warehouseName : "未指定仓";
        ErpStockBalance bal = balanceMapper.selectOne(new LambdaQueryWrapper<ErpStockBalance>()
                .eq(ErpStockBalance::getProductName, productName)
                .eq(ErpStockBalance::getWarehouseName, wh)
                .eq(ErpStockBalance::getAccountSetName, acct)
                .last("LIMIT 1"));
        if (bal == null) {
            bal = new ErpStockBalance();
            bal.setProductId(productId);
            bal.setProductName(productName);
            bal.setWarehouseId(warehouseId);
            bal.setWarehouseName(wh);
            bal.setQty(BigDecimal.ZERO);
            bal.setAmount(amountDelta);
            bal.setAccountSetName(acct);
            balanceMapper.insert(bal);
            return;
        }
        bal.setAmount(nz(bal.getAmount()).add(amountDelta));
        balanceMapper.updateById(bal);
    }

    private BigDecimal nz(BigDecimal v) {
        return v == null ? BigDecimal.ZERO : v;
    }
}
