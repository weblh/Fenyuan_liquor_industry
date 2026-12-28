# P0/P1 明细映射（字段 / 状态 / 报表）

账套上下文：`account_set_name = 广东汾源酒业有限公司`，`cloud_org_name = 临汾市航韵酒业有限公司`。

---

## 1. 主数据（P0）

### erp_partner

| 字段 | 说明 | 源线索 |
|------|------|--------|
| partner_code | 客商编码 | 基础设置往来单位 |
| partner_name | 名称 | |
| partner_type | CUSTOMER / SUPPLIER / BOTH | |
| contact / phone / address / province | 联系信息 | 客户开发/维护可关联 |
| source_mark | 同步标记 | `[GJP:...]` |

### erp_product

| 字段 | 说明 |
|------|------|
| product_code / product_name / spec / unit / series | 存货 |
| 与 BizErpRules 产品名对齐时用 canonical 名 |

### erp_warehouse

| 字段 | 说明 |
|------|------|
| warehouse_code / warehouse_name | 02→后库，05→门店前厅（见 BizErpRules） |

---

## 2. 统一单据 erp_bill（P0/P1）

### 状态机

`DRAFT` → `APPROVED` → `POSTED` →（可选）`VOID`  
退货类可从 `POSTED` 源单生成。

### 下推链（本地，不反写管家婆）

`PUR_REQ → PUR_ORDER → PUR_BILL → PUR_RETURN`  
`PUR_EST_IN → PUR_BILL`  
`SALE_ORDER → SALE_BILL → SALE_RETURN`  

接口：`POST /api/erp/bills/{id}/push-down`；新单 `ref_bill_no` 挂上游单号。

### 过账 → 往来勾稽

| 过账单据 | 生成往来 |
|----------|----------|
| PUR_BILL / PUR_RETURN | AP_PAYABLE（退货金额取反） |
| SALE_BILL / SALE_RETURN | AR_RECEIVABLE（退货金额取反） |

幂等：`erp_arap_bill.ref_bill_type + ref_bill_no`；过账单作废时往来置 VOID。

### 公共头字段

bill_no, bill_type, bill_date, biz_period, partner_id/name, warehouse_id/name,  
total_qty, total_amount, status, operator_code, account_set_name,  
source_bill_no, source_mark, remark

### 行字段 erp_bill_line

line_no, product_id/name, spec, unit, qty, price, amount, warehouse_name, remark

### bill_type 枚举（采购全 8 + 销售/库存核心）

| bill_type | 中文 | 阶段 |
|-----------|------|------|
| PUR_REQ | 请购单 | S2-2 |
| PUR_ORDER | 采购订单 | S2-1 |
| PUR_EST_IN | 估价入库单 | S2-2 |
| PUR_BILL | 采购单 | S2-1 |
| PUR_RETURN | 采购退货单 | S2-1 |
| PUR_INVOICE | 采购开票 | S2-3 |
| TRADE_FEE | 购销费用单 | S2-3 |
| PUR_FEE_ALLOC | 采购费用分配单 | S2-3 |
| SALE_ORDER | 销售订单 | S3 |
| SALE_BILL | 销售单 | S3 |
| SALE_RETURN | 销售退货单 | S3 |
| STOCK_IN | 其它入库 | S4 |
| STOCK_OUT | 其它出库 | S4 |
| STOCK_CHECK | 盘点单 | S4 |

---

## 3. 往来 erp_arap_bill（P1）

| 字段 | 说明 |
|------|------|
| arap_type | AR_RECEIVABLE / AP_PAYABLE / AR_RECEIPT / AP_PAYMENT |
| partner_*, bill_date, amount, settled_amount, balance |
| ref_bill_no / ref_bill_type | 勾稽进销单据 |
| status | OPEN / PART / CLEARED / VOID |

与现有 `fin_receivable`：新往来表为 ERP 标准模型；旧表保留给看板，后续可迁移视图。

---

## 4. 同步规则

- 方向：管家婆 → FYL only  
- 幂等键：`bill_type + source_bill_no`（有源单号时）  
- API 优先；失败可人工录入 FYL 单据（本地单 `source_mark` 为空）
