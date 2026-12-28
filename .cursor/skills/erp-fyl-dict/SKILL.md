---
name: erp-fyl-dict
description: >-
  Maps FYL/管家婆旧导出基础字典到汾源 ERP 主数据表与 CRUD。Use when working with
  ERP 字典、基础资料、客商、供应商、客户、存货、仓库、职员、结算方式、存货售价、
  采购单下拉主数据、FYL旧数据, or when seeding/importing guanjiapo master exports.
---

# ERP FYL 基础字典

会话涉及采购/销售单据下拉、基础资料 CRUD、旧数据导入时，先读本 skill，再读目录 JSON。

## 必读

1. `docs/guanjiapo/fyl-dict-catalog.json` — 行数、样例、API、前端路由
2. `docs/guanjiapo/fyl-old-export/*.csv` — 管家婆导出清洗后的列数据
3. DDL：`backend/sql/add_erp_dict_master_20261215.sql`
4. 种子：`backend/sql/seed_erp_fyl_dict_20261215.sql`（`source_mark=[GJP:FYL-OLD]`）
5. 再生种子：`python scripts/gen_fyl_dict_seed.py`
6. 生产修复：`backend/sql/fix_erp_fyl_dict_20261228.sql`（仓库乱码、单位「坛」、空客户编码）；售价补缺再跑种子（按 `product_code+unit` 幂等）
7. 辅助单位：`backend/sql/add_erp_product_aux_unit_20261228.sql`（`aux_unit1`/`unit_rate1`，口径 1辅助=N基本）；采购单切换单位会换算数量/单价并优先用该单位最近采购价

## Excel → 表 → API → 页面

| 旧表 | 表 | API | 页面 |
|------|----|-----|------|
| 供应商/客户 | erp_partner | /api/erp/partners | /base/partner |
| 存货档案 | erp_product（含 aux_unit1/unit_rate1） | /api/erp/products | /base/product |
| 仓库 | erp_warehouse | /api/erp/warehouses | /base/warehouse |
| 职员 | erp_employee | /api/erp/employees | /hr/list |
| 结算方式设置 | erp_settle_method | /api/erp/settle-methods | /base/settle-method |
| 存货售价设置 | erp_product_price | /api/erp/product-prices | /base/product-price |

单位字典：`sys_dict_data` / code=`erp_unit`。常用摘要：`erp_common_remark`。

## 采购单依赖字典

`PUR_BILL`（`frontend/src/pages/erp/purchase/bill.jsx`）需要：

- erp_partner（SUPPLIER）
- erp_warehouse
- erp_product
- erp_employee（经办人）
- erp_settle_method（结算方式）
- erp_common_remark / 行摘要
- sys_dict_data(erp_unit)

单据字段：`erp_bill.settle_method_code` / `settle_method_name`。

## 约束

- 只映射授权导出/API；禁止反编译、破解、未授权连库、反写管家婆（`write-back-enabled=false`）
- 账套默认：云主体「临汾市航韵酒业有限公司」/ 账套「广东汾源酒业有限公司」
- 新字典优先复用 BizCrudPage + createCrudApi；菜单挂在基础资料 parent=140
- 改字典结构后同步更新 catalog JSON 与本 skill 表格

## 实现落点

- 后端：`modules/erp/{partner,product,warehouse,hr,settle,price}`
- 前端：`pages/erp/base/*`、`api/modules/erp.js`
- H2：`schema-erp.sql`；生产增量：`backend/sql/add_erp_*.sql`
