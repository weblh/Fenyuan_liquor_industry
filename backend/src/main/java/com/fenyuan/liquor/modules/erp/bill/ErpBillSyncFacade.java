package com.fenyuan.liquor.modules.erp.bill;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.common.config.CmCloudProperties;
import com.fenyuan.liquor.common.exception.BusinessException;
import com.fenyuan.liquor.modules.business.common.BizErpRules;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBillService;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.common.ErpBillStatus;
import com.fenyuan.liquor.modules.erp.link.ErpMasterLinkService;
import com.fenyuan.liquor.modules.erp.stock.ErpStockPostingService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

/**
 * 管家婆 → ERP 统一单据只读写入入口（禁止反写）。
 * 同步落库为 POSTED 时：挂主档 + 往来勾稽 + 数量变动单据写库存台账。
 */
@Service
@RequiredArgsConstructor
public class ErpBillSyncFacade {

    private final ErpBillMapper billMapper;
    private final ErpBillLineMapper lineMapper;
    private final CmCloudProperties properties;
    private final ErpMasterLinkService masterLinkService;
    private final ErpArapBillService arapBillService;
    private final ErpStockPostingService stockPostingService;

    @Transactional(rollbackFor = Exception.class)
    public Long upsertFromSource(String billType, String sourceBillNo, LocalDate billDate,
                                 String partnerName, String warehouseName,
                                 BigDecimal totalQty, BigDecimal totalAmount,
                                 List<ErpBillLine> lines) {
        if (!StringUtils.hasText(billType) || !StringUtils.hasText(sourceBillNo)) {
            throw new BusinessException("同步单据缺少类型或源单号");
        }
        ErpBill exists = billMapper.selectOne(new LambdaQueryWrapper<ErpBill>()
                .eq(ErpBill::getBillType, billType)
                .eq(ErpBill::getSourceBillNo, sourceBillNo)
                .last("LIMIT 1"));

        ErpBillVO vo = new ErpBillVO();
        if (exists != null) {
            BeanUtils.copyProperties(exists, vo);
            // 重同步前冲销旧库存，避免台账重复
            stockPostingService.voidBill(exists);
        }
        vo.setBillType(billType);
        vo.setSourceBillNo(sourceBillNo);
        vo.setSourceMark(BizErpRules.ERP_BILL_SYNC_MARK + sourceBillNo + "]");
        LocalDate date = billDate != null ? billDate : LocalDate.now();
        vo.setBillDate(date);
        vo.setBizPeriod(date.toString().substring(0, 7));
        vo.setPartnerName(partnerName);
        vo.setWarehouseName(warehouseName);
        vo.setTotalQty(totalQty != null ? totalQty : BigDecimal.ZERO);
        vo.setTotalAmount(totalAmount != null ? totalAmount : BigDecimal.ZERO);
        vo.setStatus(ErpBillStatus.POSTED);
        vo.setAccountSetName(first(properties.getAccountSetName(), ErpAccountDefaults.ACCOUNT_SET_NAME));
        vo.setCloudOrgName(first(properties.getCloudOrgName(), ErpAccountDefaults.CLOUD_ORG_NAME));
        vo.setOperatorCode(first(properties.getOperatorCode(), ErpAccountDefaults.OPERATOR_CODE));
        vo.setBillNo(sourceBillNo);
        vo.setLines(lines != null ? new ArrayList<>(lines) : new ArrayList<>());

        masterLinkService.bindBillMasters(vo, preferredPartnerType(billType));

        if (exists == null) {
            billMapper.insert(vo);
        } else {
            vo.setId(exists.getId());
            billMapper.updateById(vo);
            lineMapper.delete(new LambdaQueryWrapper<ErpBillLine>().eq(ErpBillLine::getBillId, vo.getId()));
        }
        if (vo.getLines() != null) {
            int i = 1;
            for (ErpBillLine line : vo.getLines()) {
                line.setId(null);
                line.setBillId(vo.getId());
                if (line.getLineNo() == null) {
                    line.setLineNo(i++);
                }
                lineMapper.insert(line);
            }
        }

        // 管家婆已过账单据：往来 + 数量变动库存
        arapBillService.upsertFromPostedTradeBill(vo);
        stockPostingService.repostBill(vo);
        return vo.getId();
    }

    private String preferredPartnerType(String billType) {
        if (billType != null && billType.startsWith("PUR")) {
            return "SUPPLIER";
        }
        if (billType != null && billType.startsWith("SALE")) {
            return "CUSTOMER";
        }
        return "BOTH";
    }

    private String first(String value, String fallback) {
        return StringUtils.hasText(value) ? value : fallback;
    }
}
