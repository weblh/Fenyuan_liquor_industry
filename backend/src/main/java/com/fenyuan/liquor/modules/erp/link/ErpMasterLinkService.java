package com.fenyuan.liquor.modules.erp.link;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBillLine;
import com.fenyuan.liquor.modules.erp.bill.ErpBillVO;
import com.fenyuan.liquor.modules.erp.common.ErpAccountDefaults;
import com.fenyuan.liquor.modules.erp.partner.ErpPartner;
import com.fenyuan.liquor.modules.erp.partner.ErpPartnerMapper;
import com.fenyuan.liquor.modules.erp.product.ErpProduct;
import com.fenyuan.liquor.modules.erp.product.ErpProductMapper;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouse;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouseMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

/**
 * 录入时把名称与主档 ID 对齐：有 ID 补名称，有名称补/建 ID。
 */
@Service
@RequiredArgsConstructor
public class ErpMasterLinkService {

    private final ErpPartnerMapper partnerMapper;
    private final ErpProductMapper productMapper;
    private final ErpWarehouseMapper warehouseMapper;

    public void bindBillMasters(ErpBillVO vo, String preferredPartnerType) {
        if (vo == null) {
            return;
        }
        bindPartner(vo, preferredPartnerType);
        bindWarehouseHeader(vo);
        bindWarehouseTo(vo);
        if (vo.getLines() != null) {
            for (ErpBillLine line : vo.getLines()) {
                bindLineProduct(line);
                bindLineWarehouse(line, vo);
            }
        }
    }

    private void bindWarehouseTo(ErpBillVO vo) {
        if (vo.getWarehouseToId() != null) {
            ErpWarehouse w = warehouseMapper.selectById(vo.getWarehouseToId());
            if (w != null) {
                vo.setWarehouseToName(w.getWarehouseName());
            }
            return;
        }
        if (!StringUtils.hasText(vo.getWarehouseToName())) {
            return;
        }
        ErpWarehouse w = findOrCreateWarehouse(vo.getWarehouseToName().trim());
        vo.setWarehouseToId(w.getId());
        vo.setWarehouseToName(w.getWarehouseName());
    }

    private void bindPartner(ErpBillVO vo, String preferredPartnerType) {
        if (vo.getPartnerId() != null) {
            ErpPartner p = partnerMapper.selectById(vo.getPartnerId());
            if (p != null) {
                vo.setPartnerName(p.getPartnerName());
            }
            return;
        }
        if (!StringUtils.hasText(vo.getPartnerName())) {
            return;
        }
        ErpPartner exists = partnerMapper.selectOne(new LambdaQueryWrapper<ErpPartner>()
                .eq(ErpPartner::getPartnerName, vo.getPartnerName().trim())
                .last("LIMIT 1"));
        if (exists != null) {
            vo.setPartnerId(exists.getId());
            return;
        }
        ErpPartner neo = new ErpPartner();
        neo.setPartnerName(vo.getPartnerName().trim());
        neo.setPartnerType(StringUtils.hasText(preferredPartnerType) ? preferredPartnerType : "BOTH");
        neo.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        neo.setRemark("单据录入自动建档");
        partnerMapper.insert(neo);
        vo.setPartnerId(neo.getId());
    }

    private void bindWarehouseHeader(ErpBillVO vo) {
        if (vo.getWarehouseId() != null) {
            ErpWarehouse w = warehouseMapper.selectById(vo.getWarehouseId());
            if (w != null) {
                vo.setWarehouseName(w.getWarehouseName());
            }
            return;
        }
        if (!StringUtils.hasText(vo.getWarehouseName())) {
            return;
        }
        ErpWarehouse w = findOrCreateWarehouse(vo.getWarehouseName().trim());
        vo.setWarehouseId(w.getId());
        vo.setWarehouseName(w.getWarehouseName());
    }

    private void bindLineProduct(ErpBillLine line) {
        if (line.getProductId() != null) {
            ErpProduct p = productMapper.selectById(line.getProductId());
            if (p != null) {
                line.setProductName(p.getProductName());
                if (!StringUtils.hasText(line.getSpec())) {
                    line.setSpec(p.getSpec());
                }
                if (!StringUtils.hasText(line.getUnit())) {
                    line.setUnit(p.getUnit());
                }
            }
            return;
        }
        if (!StringUtils.hasText(line.getProductName())) {
            return;
        }
        ErpProduct exists = productMapper.selectOne(new LambdaQueryWrapper<ErpProduct>()
                .eq(ErpProduct::getProductName, line.getProductName().trim())
                .last("LIMIT 1"));
        if (exists != null) {
            line.setProductId(exists.getId());
            if (!StringUtils.hasText(line.getSpec())) {
                line.setSpec(exists.getSpec());
            }
            if (!StringUtils.hasText(line.getUnit())) {
                line.setUnit(exists.getUnit());
            }
            return;
        }
        ErpProduct neo = new ErpProduct();
        neo.setProductName(line.getProductName().trim());
        neo.setSpec(line.getSpec());
        neo.setUnit(StringUtils.hasText(line.getUnit()) ? line.getUnit() : "件");
        neo.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        neo.setRemark("单据录入自动建档");
        productMapper.insert(neo);
        line.setProductId(neo.getId());
    }

    private void bindLineWarehouse(ErpBillLine line, ErpBillVO vo) {
        if (line.getWarehouseId() != null) {
            ErpWarehouse w = warehouseMapper.selectById(line.getWarehouseId());
            if (w != null) {
                line.setWarehouseName(w.getWarehouseName());
            }
            return;
        }
        if (StringUtils.hasText(line.getWarehouseName())) {
            ErpWarehouse w = findOrCreateWarehouse(line.getWarehouseName().trim());
            line.setWarehouseId(w.getId());
            line.setWarehouseName(w.getWarehouseName());
            return;
        }
        if (vo.getWarehouseId() != null || StringUtils.hasText(vo.getWarehouseName())) {
            line.setWarehouseId(vo.getWarehouseId());
            line.setWarehouseName(vo.getWarehouseName());
        }
    }

    private ErpWarehouse findOrCreateWarehouse(String name) {
        ErpWarehouse exists = warehouseMapper.selectOne(new LambdaQueryWrapper<ErpWarehouse>()
                .eq(ErpWarehouse::getWarehouseName, name)
                .last("LIMIT 1"));
        if (exists != null) {
            return exists;
        }
        ErpWarehouse neo = new ErpWarehouse();
        neo.setWarehouseName(name);
        neo.setAccountSetName(ErpAccountDefaults.ACCOUNT_SET_NAME);
        neo.setRemark("单据录入自动建档");
        warehouseMapper.insert(neo);
        return neo;
    }
}
