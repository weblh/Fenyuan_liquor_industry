# 财贸 API 单据映射

账套：广东汾源酒业有限公司。方向：管家婆 → FYL 只读。

## 已接入（可 API 拉取）

| 单据 | ParamKey | VchType | FYL |
|------|----------|---------|-----|
| 采购订单 | DlyOrderData | 150 | PUR_ORDER |
| 采购单 | DlyBuyData | 34 | PUR_BILL |
| 采购退货单 | DlyBuyData | 6 | PUR_RETURN |
| 估价入库单 | DlyBuyData | 161 | PUR_EST_IN |
| 销售订单 | DlyOrderData | 151 | SALE_ORDER |
| 销售单 | DlySaleData | 11 | SALE_BILL |
| 销售退货单 | DlySaleData | 45 | SALE_RETURN |
| 其它入库 | DlyOtherData | 140 | STOCK_IN |
| 其它出库 | DlyOtherData | 141 | STOCK_OUT |
| 调拨单 | DlyOtherData | 21 | STOCK_TRANSFER |
| 报溢单 | DlyOtherData | 14 | STOCK_GAIN |
| 报损单 | DlyOtherData | 9 | STOCK_LOSS |
| 收款单 | DlyGatheringData | 4 | AR_RECEIPT |
| 付款单 | DlyPaymentData | 66 | AP_PAYMENT |
| 其他应收单 | DlyOtherGatheringData | 2 | AR_RECEIVABLE |
| 其他应付单 | DlyOtherPaymentData | 3 | AP_PAYABLE |

## 主数据（API）

| 主档 | ParamKey | FYL |
|------|----------|-----|
| 客户 | customer | erp_partner (CUSTOMER) |
| 供应商 | supplier | erp_partner (SUPPLIER) |
| 存货 | ptype | erp_product |
| 仓库 | stock | erp_warehouse |
| 计量单位 | （从 ptype.unitname 提取） | sys_dict `erp_unit` |
| 常用/行摘要 | 无公开 ParamKey | 从已同步单据 `remark` 提取 → `erp_common_remark` |

列表页「同步管家婆」：`POST /api/integration/cmcloud/sync-erp-masters?type=partner|product|warehouse|unit|remark|all`

## 公开 API 未提供（仅本地录入）

| 单据 | FYL bill_type | 说明 |
|------|---------------|------|
| 请购单 | PUR_REQ | 无公开 ParamKey |
| 采购开票 | PUR_INVOICE | 无公开 ParamKey |
| 购销费用单 | TRADE_FEE | 无公开 ParamKey |
| 采购费用分配单 | PUR_FEE_ALLOC | 无公开 ParamKey |
| 盘点单 | STOCK_CHECK | 无公开 ParamKey |

## 接口

- `POST /api/integration/cmcloud/sync-erp-bills`
- `POST /api/integration/cmcloud/sync-erp-masters?type=partner|product|warehouse|unit|remark|all`
- `POST /api/integration/cmcloud/sync-bills`（看板后追加 ERP）
- `POST /api/erp/bills/{id}/push-down`（本地下推草稿，不反写）
- `PUT /api/erp/bills/{id}/status?status=POSTED`（进销过账触发往来生成）

幂等键：`bill_type + source_bill_no`（源单号 `number`）。  
往来幂等：`ref_bill_type + ref_bill_no`。
