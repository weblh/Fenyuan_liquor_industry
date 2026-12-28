package com.fenyuan.liquor.modules.erp.bill;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBill;
import com.fenyuan.liquor.modules.erp.arap.ErpArapBillMapper;
import com.fenyuan.liquor.modules.erp.common.ErpBillTypes;
import com.fenyuan.liquor.modules.erp.partner.ErpPartner;
import com.fenyuan.liquor.modules.erp.partner.ErpPartnerMapper;
import com.fenyuan.liquor.modules.erp.product.ErpProduct;
import com.fenyuan.liquor.modules.erp.product.ErpProductMapper;
import com.fenyuan.liquor.modules.erp.stock.ErpStockLedger;
import com.fenyuan.liquor.modules.erp.stock.ErpStockLedgerMapper;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouse;
import com.fenyuan.liquor.modules.erp.warehouse.ErpWarehouseMapper;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class ErpBillRelationService {

    private final ErpBillService billService;
    private final ErpBillMapper billMapper;
    private final ErpPartnerMapper partnerMapper;
    private final ErpWarehouseMapper warehouseMapper;
    private final ErpProductMapper productMapper;
    private final ErpArapBillMapper arapBillMapper;
    private final ErpStockLedgerMapper stockLedgerMapper;

    public ErpBillRelationVO load(Long id) {
        ErpBillVO bill = billService.getDetail(id);
        ErpBillRelationVO vo = new ErpBillRelationVO();
        vo.setBill(bill);

        if (bill.getPartnerId() != null) {
            ErpPartner partner = partnerMapper.selectById(bill.getPartnerId());
            vo.setPartner(partner);
        }
        if (bill.getWarehouseId() != null) {
            ErpWarehouse warehouse = warehouseMapper.selectById(bill.getWarehouseId());
            vo.setWarehouse(warehouse);
        }

        Map<Long, ErpProduct> products = new LinkedHashMap<>();
        if (bill.getLines() != null) {
            for (ErpBillLine line : bill.getLines()) {
                if (line.getProductId() == null || products.containsKey(line.getProductId())) {
                    continue;
                }
                ErpProduct p = productMapper.selectById(line.getProductId());
                if (p != null) {
                    products.put(p.getId(), p);
                }
            }
        }
        vo.setProducts(products.values().stream().collect(Collectors.toList()));

        if (bill.getRefBillId() != null) {
            vo.setUpstream(billMapper.selectById(bill.getRefBillId()));
        } else if (StringUtils.hasText(bill.getRefBillNo())) {
            LambdaQueryWrapper<ErpBill> q = new LambdaQueryWrapper<ErpBill>()
                    .eq(ErpBill::getBillNo, bill.getRefBillNo())
                    .last("LIMIT 1");
            if (StringUtils.hasText(bill.getRefBillType())) {
                q.eq(ErpBill::getBillType, bill.getRefBillType());
            }
            vo.setUpstream(billMapper.selectOne(q));
        }

        Map<Long, ErpBill> downMap = new LinkedHashMap<>();
        List<ErpBill> byId = billMapper.selectList(new LambdaQueryWrapper<ErpBill>()
                .eq(ErpBill::getRefBillId, bill.getId())
                .orderByDesc(ErpBill::getId));
        for (ErpBill d : byId) {
            downMap.put(d.getId(), d);
        }
        if (StringUtils.hasText(bill.getBillNo())) {
            List<ErpBill> byNo = billMapper.selectList(new LambdaQueryWrapper<ErpBill>()
                    .eq(ErpBill::getRefBillNo, bill.getBillNo())
                    .ne(ErpBill::getId, bill.getId())
                    .orderByDesc(ErpBill::getId));
            for (ErpBill d : byNo) {
                downMap.putIfAbsent(d.getId(), d);
            }
        }
        vo.setDownstream(downMap.values().stream().collect(Collectors.toList()));

        vo.setArapBills(arapBillMapper.selectList(new LambdaQueryWrapper<ErpArapBill>()
                .eq(ErpArapBill::getRefBillType, bill.getBillType())
                .eq(ErpArapBill::getRefBillNo, bill.getBillNo())
                .orderByDesc(ErpArapBill::getId)));

        vo.setStockLedgers(stockLedgerMapper.selectList(new LambdaQueryWrapper<ErpStockLedger>()
                .eq(ErpStockLedger::getBillId, bill.getId())
                .orderByAsc(ErpStockLedger::getId)));

        vo.getNotes().add("单据类型：" + ErpBillTypes.labelOf(bill.getBillType()));
        vo.getNotes().add("客商：" + (vo.getPartner() != null
                ? vo.getPartner().getPartnerName() + " (#" + vo.getPartner().getId() + ")"
                : (StringUtils.hasText(bill.getPartnerName()) ? bill.getPartnerName() + "（未挂 ID）" : "无")));
        vo.getNotes().add("仓库：" + (vo.getWarehouse() != null
                ? vo.getWarehouse().getWarehouseName() + " (#" + vo.getWarehouse().getId() + ")"
                : (StringUtils.hasText(bill.getWarehouseName()) ? bill.getWarehouseName() + "（未挂 ID）" : "无")));
        vo.getNotes().add("存货主档命中 " + vo.getProducts().size() + " 个；行数 "
                + (bill.getLines() == null ? 0 : bill.getLines().size()));
        vo.getNotes().add("上游 "
                + (vo.getUpstream() == null ? "无" : vo.getUpstream().getBillType() + " " + vo.getUpstream().getBillNo())
                + "；下游 " + vo.getDownstream().size() + " 张");
        vo.getNotes().add("往来勾稽 " + vo.getArapBills().size() + " 条；库存台账 "
                + vo.getStockLedgers().size() + " 行");
        return vo;
    }
}
