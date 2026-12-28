package com.fenyuan.liquor.modules.erp.reconcile;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;

@Mapper
public interface ErpReconcileMapper {

    @Select("SELECT bill_type AS typeCode, " +
            "COUNT(*) AS totalCnt, " +
            "SUM(CASE WHEN source_bill_no IS NOT NULL AND source_bill_no <> '' THEN 1 ELSE 0 END) AS syncedCnt, " +
            "SUM(CASE WHEN source_bill_no IS NULL OR source_bill_no = '' THEN 1 ELSE 0 END) AS localCnt, " +
            "MAX(update_time) AS lastUpdate " +
            "FROM erp_bill WHERE del_flag = 0 GROUP BY bill_type ORDER BY bill_type")
    List<Map<String, Object>> groupBills();

    @Select("SELECT arap_type AS typeCode, " +
            "COUNT(*) AS totalCnt, " +
            "SUM(CASE WHEN source_bill_no IS NOT NULL AND source_bill_no <> '' THEN 1 ELSE 0 END) AS syncedCnt, " +
            "SUM(CASE WHEN source_bill_no IS NULL OR source_bill_no = '' THEN 1 ELSE 0 END) AS localCnt, " +
            "MAX(update_time) AS lastUpdate " +
            "FROM erp_arap_bill WHERE del_flag = 0 GROUP BY arap_type ORDER BY arap_type")
    List<Map<String, Object>> groupArap();

    @Select("SELECT COUNT(*) FROM erp_partner WHERE del_flag = 0")
    long countPartners();

    @Select("SELECT COUNT(*) FROM erp_product WHERE del_flag = 0")
    long countProducts();

    @Select("SELECT COUNT(*) FROM erp_warehouse WHERE del_flag = 0")
    long countWarehouses();
}
