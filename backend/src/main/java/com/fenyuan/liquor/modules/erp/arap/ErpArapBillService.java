package com.fenyuan.liquor.modules.erp.arap;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ErpArapBillService {

    private final ErpArapBillMapper mapper;

    /**
     * 进销单据过账后生成/刷新往来：采购单→应付，销售单→应收；退货取反。
     * 幂等键：ref_bill_type + ref_bill_no。
     */
    @Transactional(rollbackFor = Exception.class)
    public void upsertFromPostedTradeBill(ErpBill bill) {
        if (bill == null || !StringUtils.hasText(bill.getBillNo())) {
            return;
        }
        String arapType = resolveArapType(bill.getBillType());
        if (arapType == null) {
            return;
        }
        BigDecimal amount = bill.getTotalAmount() == null ? BigDecimal.ZERO : bill.getTotalAmount();
        if (ErpBillTypes.PUR_RETURN.equals(bill.getBillType())
                || ErpBillTypes.SALE_RETURN.equals(bill.getBillType())) {
            amount = amount.negate();
        }
        ErpArapBill exists = findByRef(bill.getBillType(), bill.getBillNo());
        if (exists == null) {
            ErpArapBill entity = new ErpArapBill();
            entity.setArapType(arapType);
            entity.setBillNo(arapType + "-" + bill.getBillNo());
            entity.setBillDate(bill.getBillDate());
            entity.setBizPeriod(bill.getBizPeriod());
            entity.setPartnerId(bill.getPartnerId());
            entity.setPartnerName(bill.getPartnerName());
            entity.setAmount(amount);
            entity.setSettledAmount(BigDecimal.ZERO);
            entity.setStatus("OPEN");
            entity.setRefBillType(bill.getBillType());
            entity.setRefBillNo(bill.getBillNo());
            entity.setAccountSetName(bill.getAccountSetName());
            entity.setSourceBillNo(bill.getSourceBillNo());
            entity.setSourceMark(StringUtils.hasText(bill.getSourceMark())
                    ? bill.getSourceMark()
                    : "[GJP:BILL:POST:" + bill.getBillType() + ":" + bill.getBillNo() + "]");
            entity.setRemark("由 " + ErpBillTypes.labelOf(bill.getBillType()) + " 过账生成");
            applyDefaults(entity);
            normalizeAmounts(entity);
            mapper.insert(entity);
            return;
        }
        if ("CLEARED".equals(exists.getStatus()) || "VOID".equals(exists.getStatus())) {
            return;
        }
        exists.setPartnerId(bill.getPartnerId());
        exists.setPartnerName(bill.getPartnerName());
        exists.setBillDate(bill.getBillDate());
        exists.setBizPeriod(bill.getBizPeriod());
        exists.setAmount(amount);
        exists.setStatus("OPEN");
        normalizeAmounts(exists);
        mapper.updateById(exists);
    }

    @Transactional(rollbackFor = Exception.class)
    public void voidByRefBill(String billType, String billNo) {
        ErpArapBill exists = findByRef(billType, billNo);
        if (exists == null) {
            return;
        }
        ErpArapBill patch = new ErpArapBill();
        patch.setId(exists.getId());
        patch.setStatus("VOID");
        patch.setBalanceAmount(BigDecimal.ZERO);
        mapper.updateById(patch);
    }

    private ErpArapBill findByRef(String billType, String billNo) {
        if (!StringUtils.hasText(billType) || !StringUtils.hasText(billNo)) {
            return null;
        }
        return mapper.selectOne(new LambdaQueryWrapper<ErpArapBill>()
                .eq(ErpArapBill::getRefBillType, billType)
                .eq(ErpArapBill::getRefBillNo, billNo)
                .last("LIMIT 1"));
    }

    private String resolveArapType(String billType) {
        if (ErpBillTypes.PUR_BILL.equals(billType) || ErpBillTypes.PUR_RETURN.equals(billType)) {
            return "AP_PAYABLE";
        }
        if (ErpBillTypes.SALE_BILL.equals(billType) || ErpBillTypes.SALE_RETURN.equals(billType)) {
            return "AR_RECEIVABLE";
        }
        return null;
    }

    public PageResult<ErpArapBill> page(long current, long size, String arapType,
                                        String billNo, String partnerName, String status) {
        Page<ErpArapBill> page = mapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpArapBill>()
                        .eq(StrUtil.isNotBlank(arapType), ErpArapBill::getArapType, arapType)
                        .like(StrUtil.isNotBlank(billNo), ErpArapBill::getBillNo, billNo)
                        .like(StrUtil.isNotBlank(partnerName), ErpArapBill::getPartnerName, partnerName)
                        .eq(StrUtil.isNotBlank(status), ErpArapBill::getStatus, status)
                        .orderByDesc(ErpArapBill::getBillDate)
                        .orderByDesc(ErpArapBill::getId));
        return PageResult.of(page);
    }

    public ErpArapBill getById(Long id) {
        ErpArapBill entity = mapper.selectById(id);
        if (entity == null) {
            throw new BusinessException("往来单据不存在");
        }
        return entity;
    }

    @Transactional(rollbackFor = Exception.class)
    public void create(ErpArapBill entity) {
        if (!StringUtils.hasText(entity.getArapType())) {
            throw new BusinessException("往来类型不能为空");
        }
        if (!StringUtils.hasText(entity.getBillNo())) {
            entity.setBillNo(entity.getArapType() + LocalDateTime.now()
                    .format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss")));
        }
        applyDefaults(entity);
        normalizeAmounts(entity);
        mapper.insert(entity);
        applySettleIfPayment(entity, entity.getAmount());
    }

    @Transactional(rollbackFor = Exception.class)
    public void update(Long id, ErpArapBill entity) {
        ErpArapBill old = getById(id);
        if (isSettleDoc(old.getArapType()) && !"VOID".equals(old.getStatus())) {
            applySettleIfPayment(old, nz(old.getAmount()).negate());
        }
        entity.setId(id);
        applyDefaults(entity);
        normalizeAmounts(entity);
        mapper.updateById(entity);
        if (isSettleDoc(entity.getArapType()) && !"VOID".equals(entity.getStatus())) {
            applySettleIfPayment(entity, entity.getAmount());
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void deleteByIds(String ids) {
        if (!StringUtils.hasText(ids)) {
            return;
        }
        List<Long> idList = Arrays.stream(ids.split(","))
                .filter(StringUtils::hasText)
                .map(Long::valueOf)
                .collect(Collectors.toList());
        for (Long id : idList) {
            ErpArapBill old = mapper.selectById(id);
            if (old != null && isSettleDoc(old.getArapType()) && !"VOID".equals(old.getStatus())) {
                applySettleIfPayment(old, nz(old.getAmount()).negate());
            }
        }
        if (!idList.isEmpty()) {
            mapper.deleteBatchIds(idList);
        }
    }

    /** 同步收付款写入后，按 ref_bill_no 尝试核销目标应收/应付 */
    @Transactional(rollbackFor = Exception.class)
    public void settleLinkedAfterSync(ErpArapBill settleDoc) {
        if (settleDoc == null || !isSettleDoc(settleDoc.getArapType())
                || !StringUtils.hasText(settleDoc.getRefBillNo())) {
            return;
        }
        applySettleIfPayment(settleDoc, nz(settleDoc.getAmount()));
    }

    /**
     * 收款/付款：ref_bill_no 指向应收/应付单号（或进销 ref_bill_no）时核销已结金额。
     */
    private void applySettleIfPayment(ErpArapBill settleDoc, BigDecimal delta) {
        if (settleDoc == null || !isSettleDoc(settleDoc.getArapType()) || delta == null
                || delta.compareTo(BigDecimal.ZERO) == 0 || !StringUtils.hasText(settleDoc.getRefBillNo())) {
            return;
        }
        String targetType = "AR_RECEIPT".equals(settleDoc.getArapType()) ? "AR_RECEIVABLE" : "AP_PAYABLE";
        ErpArapBill target = mapper.selectOne(new LambdaQueryWrapper<ErpArapBill>()
                .eq(ErpArapBill::getArapType, targetType)
                .eq(ErpArapBill::getBillNo, settleDoc.getRefBillNo().trim())
                .ne(ErpArapBill::getStatus, "VOID")
                .last("LIMIT 1"));
        if (target == null) {
            target = mapper.selectOne(new LambdaQueryWrapper<ErpArapBill>()
                    .eq(ErpArapBill::getArapType, targetType)
                    .eq(ErpArapBill::getRefBillNo, settleDoc.getRefBillNo().trim())
                    .ne(ErpArapBill::getStatus, "VOID")
                    .last("LIMIT 1"));
        }
        if (target == null) {
            return;
        }
        BigDecimal settled = nz(target.getSettledAmount()).add(delta);
        if (settled.compareTo(BigDecimal.ZERO) < 0) {
            settled = BigDecimal.ZERO;
        }
        BigDecimal amount = nz(target.getAmount());
        if (settled.compareTo(amount) > 0) {
            settled = amount;
        }
        target.setSettledAmount(settled);
        target.setBalanceAmount(amount.subtract(settled));
        if (target.getBalanceAmount().compareTo(BigDecimal.ZERO) == 0) {
            target.setStatus("CLEARED");
        } else if (settled.compareTo(BigDecimal.ZERO) > 0) {
            target.setStatus("PART");
        } else {
            target.setStatus("OPEN");
        }
        mapper.updateById(target);
    }

    private boolean isSettleDoc(String arapType) {
        return "AR_RECEIPT".equals(arapType) || "AP_PAYMENT".equals(arapType);
    }

    private BigDecimal nz(BigDecimal v) {
        return v == null ? BigDecimal.ZERO : v;
    }

    private void applyDefaults(ErpArapBill entity) {
        if (!StringUtils.hasText(entity.getAccountSetName())) {
            entity.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (entity.getBillDate() == null) {
            entity.setBillDate(LocalDate.now());
        }
        if (!StringUtils.hasText(entity.getBizPeriod())) {
            entity.setBizPeriod(entity.getBillDate().format(DateTimeFormatter.ofPattern("yyyy-MM")));
        }
        if (!StringUtils.hasText(entity.getStatus())) {
            entity.setStatus("OPEN");
        }
    }

    private void normalizeAmounts(ErpArapBill entity) {
        BigDecimal amount = entity.getAmount() == null ? BigDecimal.ZERO : entity.getAmount();
        BigDecimal settled = entity.getSettledAmount() == null ? BigDecimal.ZERO : entity.getSettledAmount();
        entity.setAmount(amount);
        entity.setSettledAmount(settled);
        entity.setBalanceAmount(amount.subtract(settled));
    }
}
