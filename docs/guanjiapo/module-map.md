# 管家婆模块 → 汾源系统 总映射（已确认）

确认日期：2026-12-02  
账套：`广东汾源酒业有限公司`（云主体：`临汾市航韵酒业有限公司`）  
策略：全工程纳入；近端 P0/P1 深做，远端 P2/P3 菜单+表结构预留后填业务。

| # | 源模块 | FYL 落点 | 优先级 | 本期深度 |
|---|--------|----------|--------|----------|
| 1 | 采购管理 | `/purchase/*` + `erp_bill` 采购类型 | P1 | 8 单据全量 |
| 2 | 销售管理 | `/sales/*` + 现有 Business 看板 | P0 | 订单/销货/退货 + 看板保留 |
| 3 | 库存管理 | `/inventory/*` + `Business/Inventory` | P0 | 出入库/盘点 + 库存快照 |
| 4 | 仓配管理 | `/wms/*` | P2 | 菜单+占位，后续填单 |
| 5 | 项目管理 | `/project/*` + `erp_project` | P3 | 主档 CRUD 已落地 |
| 6 | 营销管理 | `/marketing/*` + PriceCompare | P2 | 菜单+衔接比价 |
| 7 | 往来管理 | `/arap/*` + Receivable | P1 | 应收/应付/收付款 |
| 8 | 费用管理 | `/expense/*` | P2 | 与购销费用单衔接后做 |
| 9 | 总账管理 | 金蝶通道 | P3 | 不重复造总账 |
| 10 | 出纳管理 | 金蝶银行凭证 | P3 | 不重复造出纳账 |
| 11 | 人事管理 | `/hr/*` + `erp_employee` | P3 | 员工主档 CRUD 已落地 |
| 12 | 资产管理 | `/asset/*` + `erp_asset` | P3 | 资产主档 CRUD 已落地 |
| 13 | 基础设置 | `/base/*` + System | P0 | 客商/存货/仓库/常用摘要；计量单位字典 |
| 14 | 系统维护 | System / 管家婆同步 | — | 同步只读；运维用 FYL 系统管理 |

## 统一单据模型

源多单据在 FYL 落为：

- `erp_partner` 客商（客户/供应商）
- `erp_product` 存货
- `erp_warehouse` 仓库
- `erp_bill` + `erp_bill_line`（`bill_type` 区分单据种类）
- `erp_arap_bill` 往来收付

同步字段：`source_bill_no`、`source_mark`（`[GJP:BILL:...]`）、`biz_period`、`account_set_name`。

表间关联与流程图：见 [`table-relations.md`](table-relations.md)（含 Mermaid ER/采购/销售/时序图）。  
系统内查看：`/base/relations`。  
核心链：`erp_partner/product/warehouse` ← 单据头/行 ID → 过账 → `erp_arap_bill` + `erp_stock_ledger` → `erp_stock_balance`；上下游靠 `ref_bill_id/type/no`。
