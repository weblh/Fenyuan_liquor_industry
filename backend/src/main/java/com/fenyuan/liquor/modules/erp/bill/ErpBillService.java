package com.fenyuan.liquor.modules.erp.bill;

import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.common.result.PageResult;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBillService;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillStatus;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import com.fenyuan.liquor.modules.erp.fee.ErpFeePostingService;
import com.fenyuan.liquor.modules.erp.link.ErpMasterLinkService;
import com.fenyuan.liquor.modules.erp.stock.ErpStockPostingService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ErpBillService {

    private static final Map<String, String> PUSH_DOWN_MAP;

    static {
        Map<String, String> m = new HashMap<>();
        m.put(ErpBillTypes.PUR_REQ, ErpBillTypes.PUR_ORDER);
        m.put(ErpBillTypes.PUR_ORDER, ErpBillTypes.PUR_BILL);
        m.put(ErpBillTypes.PUR_EST_IN, ErpBillTypes.PUR_BILL);
        m.put(ErpBillTypes.PUR_BILL, ErpBillTypes.PUR_RETURN);
        m.put(ErpBillTypes.SALE_ORDER, ErpBillTypes.SALE_BILL);
        m.put(ErpBillTypes.SALE_BILL, ErpBillTypes.SALE_RETURN);
        PUSH_DOWN_MAP = Collections.unmodifiableMap(m);
    }

    private final ErpBillMapper billMapper;
    private final ErpBillLineMapper lineMapper;
    private final ErpArapBillService arapBillService;
    private final ErpMasterLinkService masterLinkService;
    private final ErpStockPostingService stockPostingService;
    private final ErpFeePostingService feePostingService;

    public PageResult<ErpBill> page(long current, long size, String billType, String billNo,
                                    String partnerName, String status, String dateFrom, String dateTo) {
        LocalDate from = parseDate(dateFrom);
        LocalDate to = parseDate(dateTo);
        Page<ErpBill> page = billMapper.selectPage(new Page<>(current, size),
                new LambdaQueryWrapper<ErpBill>()
                        .eq(StrUtil.isNotBlank(billType), ErpBill::getBillType, billType)
                        .like(StrUtil.isNotBlank(billNo), ErpBill::getBillNo, billNo)
                        .like(StrUtil.isNotBlank(partnerName), ErpBill::getPartnerName, partnerName)
                        .eq(StrUtil.isNotBlank(status), ErpBill::getStatus, status)
                        .ge(from != null, ErpBill::getBillDate, from)
                        .le(to != null, ErpBill::getBillDate, to)
                        .orderByDesc(ErpBill::getBillDate)
                        .orderByDesc(ErpBill::getId));
        return PageResult.of(page);
    }

    public ErpBillVO getDetail(Long id) {
        ErpBill bill = billMapper.selectById(id);
        if (bill == null) {
            throw new BusinessException("单据不存在");
        }
        ErpBillVO vo = new ErpBillVO();
        BeanUtils.copyProperties(bill, vo);
        List<ErpBillLine> lines = lineMapper.selectList(new LambdaQueryWrapper<ErpBillLine>()
                .eq(ErpBillLine::getBillId, id)
                .orderByAsc(ErpBillLine::getLineNo)
                .orderByAsc(ErpBillLine::getId));
        vo.setLines(lines);
        return vo;
    }

    @Transactional(rollbackFor = Exception.class)
    public void create(ErpBillVO vo) {
        if (!StringUtils.hasText(vo.getBillType())) {
            throw new BusinessException("单据类型不能为空");
        }
        if (!ErpBillTypes.allLabels().containsKey(vo.getBillType())) {
            throw new BusinessException("不支持的单据类型: " + vo.getBillType());
        }
        applyDefaults(vo);
        masterLinkService.bindBillMasters(vo, preferredPartnerType(vo.getBillType()));
        resolveUpstreamRef(vo);
        if (!StringUtils.hasText(vo.getBillNo())) {
            vo.setBillNo(genBillNo(vo.getBillType()));
        }
        vo.setStatus(ErpBillStatus.normalize(vo.getStatus()));
        if (!ErpBillStatus.DRAFT.equals(vo.getStatus())
                && !ErpBillStatus.APPROVED.equals(vo.getStatus())
                && !ErpBillStatus.POSTED.equals(vo.getStatus())) {
            vo.setStatus(ErpBillStatus.DRAFT);
        }
        recalcTotals(vo);
        billMapper.insert(vo);
        saveLines(vo.getId(), vo.getLines());
        if (ErpBillStatus.POSTED.equals(vo.getStatus())) {
            arapBillService.upsertFromPostedTradeBill(vo);
            stockPostingService.postBill(vo);
            feePostingService.postFee(vo);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void update(Long id, ErpBillVO vo) {
        ErpBill exists = billMapper.selectById(id);
        if (exists == null) {
            throw new BusinessException("单据不存在");
        }
        if (!ErpBillStatus.isEditable(exists.getStatus())) {
            throw new BusinessException("当前状态「" + ErpBillStatus.label(exists.getStatus()) + "」不可编辑");
        }
        // 同步单默认允许改备注类字段，但禁止改掉源单号
        if (StringUtils.hasText(exists.getSourceBillNo())) {
            vo.setSourceBillNo(exists.getSourceBillNo());
            vo.setSourceMark(exists.getSourceMark());
        }
        vo.setId(id);
        if (!StringUtils.hasText(vo.getBillType())) {
            vo.setBillType(exists.getBillType());
        }
        if (!StringUtils.hasText(vo.getBillNo())) {
            vo.setBillNo(exists.getBillNo());
        }
        // 编辑不改状态，走 changeStatus
        vo.setStatus(exists.getStatus());
        applyDefaults(vo);
        masterLinkService.bindBillMasters(vo, preferredPartnerType(vo.getBillType()));
        resolveUpstreamRef(vo);
        recalcTotals(vo);
        billMapper.updateById(vo);
        lineMapper.delete(new LambdaQueryWrapper<ErpBillLine>().eq(ErpBillLine::getBillId, id));
        saveLines(id, vo.getLines());
    }

    @Transactional(rollbackFor = Exception.class)
    public void deleteByIds(String ids) {
        List<Long> idList = parseIds(ids);
        for (Long id : idList) {
            ErpBill bill = billMapper.selectById(id);
            if (bill == null) {
                continue;
            }
            if (!ErpBillStatus.isDeletable(bill.getStatus())) {
                throw new BusinessException("单据 " + bill.getBillNo() + " 状态为「"
                        + ErpBillStatus.label(bill.getStatus()) + "」，不可删除（可先作废）");
            }
            lineMapper.delete(new LambdaQueryWrapper<ErpBillLine>().eq(ErpBillLine::getBillId, id));
            billMapper.deleteById(id);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public void changeStatus(Long id, String status) {
        ErpBill bill = billMapper.selectById(id);
        if (bill == null) {
            throw new BusinessException("单据不存在");
        }
        if (!StringUtils.hasText(status)) {
            throw new BusinessException("状态不能为空");
        }
        String from = bill.getStatus();
        String target = ErpBillStatus.normalize(status);
        ErpBillStatus.assertTransition(from, target);
        ErpBill patch = new ErpBill();
        patch.setId(id);
        patch.setStatus(target);
        billMapper.updateById(patch);

        bill.setStatus(target);
        if (ErpBillStatus.POSTED.equals(target)) {
            // 进销数量变动 → 库存；进销货 → 往来；费用分配 → 成本分摊
            arapBillService.upsertFromPostedTradeBill(bill);
            stockPostingService.repostBill(bill);
            feePostingService.postFee(bill);
        } else if (ErpBillStatus.VOID.equals(target) && ErpBillStatus.POSTED.equals(from)) {
            arapBillService.voidByRefBill(bill.getBillType(), bill.getBillNo());
            stockPostingService.voidBill(bill);
            feePostingService.voidFee(bill);
        }
    }

    @Transactional(rollbackFor = Exception.class)
    public int batchChangeStatus(String ids, String status) {
        List<Long> idList = parseIds(ids);
        int n = 0;
        for (Long id : idList) {
            changeStatus(id, status);
            n++;
        }
        return n;
    }

    /**
     * 单据下推：请购→订单→采购单→退货；销售订单→销售单→退货；估价入库→采购单。
     * 生成草稿，ref_bill_no 挂源单号，不反写管家婆。
     */
    @Transactional(rollbackFor = Exception.class)
    public ErpBillVO pushDown(Long id, String targetBillType) {
        ErpBillVO src = getDetail(id);
        if (ErpBillStatus.VOID.equals(ErpBillStatus.normalize(src.getStatus()))) {
            throw new BusinessException("作废单据不可下推");
        }
        String defaultTarget = PUSH_DOWN_MAP.get(src.getBillType());
        if (!StringUtils.hasText(defaultTarget)) {
            throw new BusinessException("单据类型 " + src.getBillType() + " 无默认下推目标");
        }
        String target = StringUtils.hasText(targetBillType) ? targetBillType : defaultTarget;
        if (!defaultTarget.equals(target)) {
            throw new BusinessException("本单仅支持下推为「" + ErpBillTypes.labelOf(defaultTarget) + "」");
        }

        ErpBillVO neo = new ErpBillVO();
        neo.setBillType(target);
        neo.setBillDate(LocalDate.now());
        neo.setPartnerId(src.getPartnerId());
        neo.setPartnerName(src.getPartnerName());
        neo.setWarehouseId(src.getWarehouseId());
        neo.setWarehouseName(src.getWarehouseName());
        neo.setStatus(ErpBillStatus.DRAFT);
        neo.setRefBillNo(src.getBillNo());
        neo.setRefBillType(src.getBillType());
        neo.setRefBillId(src.getId());
        neo.setRemark("下推自 " + ErpBillTypes.labelOf(src.getBillType()) + " " + src.getBillNo());
        if (src.getLines() != null) {
            neo.setLines(src.getLines().stream().map(line -> {
                ErpBillLine copy = new ErpBillLine();
                BeanUtils.copyProperties(line, copy);
                copy.setId(null);
                copy.setBillId(null);
                return copy;
            }).collect(Collectors.toList()));
        }
        create(neo);
        return getDetail(neo.getId());
    }

    public String defaultPushTarget(String billType) {
        return PUSH_DOWN_MAP.get(billType);
    }

    private void applyDefaults(ErpBillVO vo) {
        if (!StringUtils.hasText(vo.getAccountSetName())) {
            vo.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        }
        if (!StringUtils.hasText(vo.getCloudOrgName())) {
            vo.setCloudOrgName(ErpAccountDefaults.CLOUD_ORG_NAME);
        }
        if (!StringUtils.hasText(vo.getOperatorCode())) {
            vo.setOperatorCode(ErpAccountDefaults.OPERATOR_CODE);
        }
        if (vo.getBillDate() == null) {
            vo.setBillDate(LocalDate.now());
        }
        if (!StringUtils.hasText(vo.getBizPeriod())) {
            vo.setBizPeriod(vo.getBillDate().format(DateTimeFormatter.ofPattern("yyyy-MM")));
        }
    }

    private String preferredPartnerType(String billType) {
        if (billType == null) {
            return "BOTH";
        }
        if (billType.startsWith("PUR") || ErpBillTypes.TRADE_FEE.equals(billType)
                || ErpBillTypes.PUR_FEE_ALLOC.equals(billType)) {
            return "SUPPLIER";
        }
        if (billType.startsWith("SALE")) {
            return "CUSTOMER";
        }
        return "BOTH";
    }

    /** 根据上游单号回填 ref_bill_id / ref_bill_type */
    private void resolveUpstreamRef(ErpBillVO vo) {
        if (vo.getRefBillId() != null) {
            ErpBill up = billMapper.selectById(vo.getRefBillId());
            if (up != null) {
                vo.setRefBillNo(up.getBillNo());
                vo.setRefBillType(up.getBillType());
            }
            return;
        }
        if (!StringUtils.hasText(vo.getRefBillNo())) {
            return;
        }
        LambdaQueryWrapper<ErpBill> q = new LambdaQueryWrapper<ErpBill>()
                .eq(ErpBill::getBillNo, vo.getRefBillNo().trim());
        if (StringUtils.hasText(vo.getRefBillType())) {
            q.eq(ErpBill::getBillType, vo.getRefBillType());
        }
        q.last("LIMIT 1");
        ErpBill up = billMapper.selectOne(q);
        if (up != null) {
            vo.setRefBillId(up.getId());
            vo.setRefBillType(up.getBillType());
        }
    }

    private void recalcTotals(ErpBillVO vo) {
        List<ErpBillLine> lines = vo.getLines();
        BigDecimal qty = BigDecimal.ZERO;
        BigDecimal amount = BigDecimal.ZERO;
        if (lines != null) {
            int i = 1;
            for (ErpBillLine line : lines) {
                if (!isMeaningfulLine(line)) {
                    continue;
                }
                if (line.getLineNo() == null) {
                    line.setLineNo(i);
                }
                i++;
                BigDecimal q = line.getQty() == null ? BigDecimal.ZERO : line.getQty();
                BigDecimal p = line.getPrice() == null ? BigDecimal.ZERO : line.getPrice();
                BigDecimal a = line.getAmount() != null ? line.getAmount() : q.multiply(p);
                line.setAmount(a);
                qty = qty.add(q);
                amount = amount.add(a);
            }
        }
        vo.setTotalQty(qty);
        vo.setTotalAmount(amount);
    }

    private void saveLines(Long billId, List<ErpBillLine> lines) {
        if (lines == null || lines.isEmpty()) {
            return;
        }
        int i = 1;
        for (ErpBillLine line : lines) {
            // 跳过空白占位行（管家婆录入默认 15 行）
            if (!isMeaningfulLine(line)) {
                continue;
            }
            line.setId(null);
            line.setBillId(billId);
            line.setLineNo(i++);
            lineMapper.insert(line);
        }
    }

    private boolean isMeaningfulLine(ErpBillLine line) {
        if (line == null) {
            return false;
        }
        if (line.getProductId() != null) {
            return true;
        }
        if (StringUtils.hasText(line.getProductName())) {
            return true;
        }
        BigDecimal q = line.getQty();
        return q != null && q.compareTo(BigDecimal.ZERO) != 0;
    }

    private LocalDate parseDate(String value) {
        if (!StringUtils.hasText(value)) {
            return null;
        }
        try {
            return LocalDate.parse(value.trim());
        } catch (Exception e) {
            return null;
        }
    }

    private String genBillNo(String billType) {
        return billType + LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmss"));
    }

    private List<Long> parseIds(String ids) {
        if (!StringUtils.hasText(ids)) {
            return java.util.Collections.emptyList();
        }
        return Arrays.stream(ids.split(","))
                .filter(StringUtils::hasText)
                .map(Long::valueOf)
                .collect(Collectors.toList());
    }
}
