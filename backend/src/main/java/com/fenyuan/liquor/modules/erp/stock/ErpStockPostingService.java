package com.fenyuan.liquor.modules.erp.stock;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLine;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLineMapper;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpStockRules;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.util.List;

/**
 * 过账写库存台账并汇总余额；作废冲销。
 * 进销数量变动、调拨双仓、盘点实盘差均驱动库存。
 */
@Service
@RequiredArgsConstructor
public class ErpStockPostingService {

    private final ErpStockLedgerMapper ledgerMapper;
    private final ErpStockBalanceMapper balanceMapper;
    private final ErpBillLineMapper lineMapper;

    public boolean affectsStock(String billType) {
        return ErpStockRules.affectsStock(billType);
    }

    @Transactional(rollbackFor = Exception.class)
    public void repostBill(ErpBill bill) {
        if (bill == null) {
            return;
        }
        voidBill(bill);
        postBill(bill);
    }

    @Transactional(rollbackFor = Exception.class)
    public void postBill(ErpBill bill) {
        if (bill == null || !affectsStock(bill.getBillType())) {
            return;
        }
        Long posted = ledgerMapper.selectCount(new LambdaQueryWrapper<ErpStockLedger>()
                .eq(ErpStockLedger::getBillId, bill.getId())
                .eq(ErpStockLedger::getStatus, "POSTED"));
        if (posted != null && posted > 0) {
            return;
        }
        List<ErpBillLine> lines = lineMapper.selectList(new LambdaQueryWrapper<ErpBillLine>()
                .eq(ErpBillLine::getBillId, bill.getId())
                .orderByAsc(ErpBillLine::getLineNo));
        if (lines == null || lines.isEmpty()) {
            return;
        }
        String acct = StringUtils.hasText(bill.getAccountSetName())
                ? bill.getAccountSetName() : ErpAccountDefaults.ACCOUNT_SET_NAME;

        if (ErpStockRules.isTransfer(bill.getBillType())) {
            postTransfer(bill, lines, acct);
            return;
        }
        if (ErpStockRules.isCheck(bill.getBillType())) {
            postCheck(bill, lines, acct);
            return;
        }

        int sign = ErpStockRules.qtySign(bill.getBillType());
        if (sign == 0) {
            return;
        }
        boolean inbound = sign > 0;
        for (ErpBillLine line : lines) {
            if (!StringUtils.hasText(line.getProductName())) {
                continue;
            }
            BigDecimal qty = nz(line.getQty());
            BigDecimal amount = nz(line.getAmount());
            writeLedger(bill, line,
                    resolveWhId(line, bill), resolveWhName(line, bill),
                    qty.multiply(BigDecimal.valueOf(sign)),
                    amount.multiply(BigDecimal.valueOf(sign)),
                    inbound ? "IN" : "OUT", acct);
        }
    }

    /** 调拨：出仓 -qty，入仓 +qty */
    private void postTransfer(ErpBill bill, List<ErpBillLine> lines, String acct) {
        String outName = StringUtils.hasText(bill.getWarehouseName()) ? bill.getWarehouseName() : "未指定出仓";
        Long outId = bill.getWarehouseId();
        String inName = StringUtils.hasText(bill.getWarehouseToName()) ? bill.getWarehouseToName() : "未指定入仓";
        Long inId = bill.getWarehouseToId();
        for (ErpBillLine line : lines) {
            if (!StringUtils.hasText(line.getProductName())) {
                continue;
            }
            BigDecimal qty = nz(line.getQty());
            BigDecimal amount = nz(line.getAmount());
            writeLedger(bill, line, outId, outName, qty.negate(), amount.negate(), "OUT", acct);
            writeLedger(bill, line, inId, inName, qty, amount, "IN", acct);
        }
    }

    /**
     * 盘点：行 qty=实盘数量；差额 = 实盘 - 当前余额，写入台账。
     */
    private void postCheck(ErpBill bill, List<ErpBillLine> lines, String acct) {
        for (ErpBillLine line : lines) {
            if (!StringUtils.hasText(line.getProductName())) {
                continue;
            }
            Long whId = resolveWhId(line, bill);
            String whName = resolveWhName(line, bill);
            BigDecimal book = currentQty(line.getProductName(), whName, acct);
            BigDecimal actual = nz(line.getQty());
            BigDecimal delta = actual.subtract(book);
            if (delta.compareTo(BigDecimal.ZERO) == 0) {
                continue;
            }
            BigDecimal unit = nz(line.getPrice());
            BigDecimal amountDelta = delta.multiply(unit);
            writeLedger(bill, line, whId, whName, delta, amountDelta,
                    delta.signum() >= 0 ? "IN" : "OUT", acct);
        }
    }

    private void writeLedger(ErpBill bill, ErpBillLine line, Long whId, String whName,
                             BigDecimal qtyDelta, BigDecimal amountDelta, String direction, String acct) {
        ErpStockLedger ledger = new ErpStockLedger();
        ledger.setBillId(bill.getId());
        ledger.setBillNo(bill.getBillNo());
        ledger.setBillType(bill.getBillType());
        ledger.setBillLineId(line.getId());
        ledger.setBillDate(bill.getBillDate());
        ledger.setPartnerId(bill.getPartnerId());
        ledger.setPartnerName(bill.getPartnerName());
        ledger.setProductId(line.getProductId());
        ledger.setProductName(line.getProductName());
        ledger.setWarehouseId(whId);
        ledger.setWarehouseName(whName);
        ledger.setQtyDelta(qtyDelta);
        ledger.setAmountDelta(amountDelta);
        ledger.setDirection(direction);
        ledger.setStatus("POSTED");
        ledger.setAccountSetName(acct);
        ledgerMapper.insert(ledger);
        applyBalance(line.getProductId(), line.getProductName(), whId, whName, qtyDelta, amountDelta, acct);
    }

    private BigDecimal currentQty(String productName, String warehouseName, String acct) {
        ErpStockBalance bal = balanceMapper.selectOne(new LambdaQueryWrapper<ErpStockBalance>()
                .eq(ErpStockBalance::getProductName, productName)
                .eq(ErpStockBalance::getWarehouseName, warehouseName)
                .eq(ErpStockBalance::getAccountSetName, acct)
                .last("LIMIT 1"));
        return bal == null ? BigDecimal.ZERO : nz(bal.getQty());
    }

    private Long resolveWhId(ErpBillLine line, ErpBill bill) {
        return line.getWarehouseId() != null ? line.getWarehouseId() : bill.getWarehouseId();
    }

    private String resolveWhName(ErpBillLine line, ErpBill bill) {
        if (StringUtils.hasText(line.getWarehouseName())) {
            return line.getWarehouseName();
        }
        if (StringUtils.hasText(bill.getWarehouseName())) {
            return bill.getWarehouseName();
        }
        return "未指定仓";
    }

    @Transactional(rollbackFor = Exception.class)
    public void voidBill(ErpBill bill) {
        if (bill == null || bill.getId() == null) {
            return;
        }
        List<ErpStockLedger> ledgers = ledgerMapper.selectList(new LambdaQueryWrapper<ErpStockLedger>()
                .eq(ErpStockLedger::getBillId, bill.getId())
                .eq(ErpStockLedger::getStatus, "POSTED"));
        for (ErpStockLedger ledger : ledgers) {
            applyBalance(ledger.getProductId(), ledger.getProductName(),
                    ledger.getWarehouseId(), ledger.getWarehouseName(),
                    ledger.getQtyDelta().negate(), ledger.getAmountDelta().negate(),
                    ledger.getAccountSetName());
            ErpStockLedger patch = new ErpStockLedger();
            patch.setId(ledger.getId());
            patch.setStatus("VOID");
            ledgerMapper.updateById(patch);
        }
    }

    private void applyBalance(Long productId, String productName, Long warehouseId, String warehouseName,
                              BigDecimal qtyDelta, BigDecimal amountDelta, String accountSetName) {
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
            bal.setQty(qtyDelta);
            bal.setAmount(amountDelta);
            bal.setAccountSetName(acct);
            balanceMapper.insert(bal);
            return;
        }
        bal.setProductId(productId != null ? productId : bal.getProductId());
        bal.setWarehouseId(warehouseId != null ? warehouseId : bal.getWarehouseId());
        bal.setQty(nz(bal.getQty()).add(qtyDelta));
        bal.setAmount(nz(bal.getAmount()).add(amountDelta));
        balanceMapper.updateById(bal);
    }

    private BigDecimal nz(BigDecimal v) {
        return v == null ? BigDecimal.ZERO : v;
    }
}
