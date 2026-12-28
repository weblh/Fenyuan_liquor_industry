# 全量逆向分期路线图

目标：将管家婆云财贸+业务能力完整落到 FYL；**只读同步、API 为主、不反写**。

| 阶段 | 内容 | 退出标准 |
|------|------|----------|
| S0 | 文档门禁 + 账套上下文 + 统一单据模型 | 本文与 CONFIRMATION 生效；表结构可执行 |
| S1 | 基础设置：客商/存货/仓库 | CRUD + 菜单可用；可被单据引用 |
| S2 | 采购 8 单（按 CONFIRMATION 顺序） | 主路径订单→采购单→退货可录入/查询；可挂 source 单号 |
| S3 | 销售订单/销货/退货 + 衔接现有看板 | 单据与看板字段可对账说明 |
| S4 | 库存出入库/盘点 + 库存快照 | 与 `biz_inventory` 策略说明清晰 |
| S5 | 往来应收应付收付款 | 与采购/销售金额勾稽 |
| S6 | 仓配/营销/费用 | 按实机菜单补单据与报表 |
| S7 | 项目/人事/资产占位转实 | 业务确认后填 |
| S8 | 总账/出纳 | 仅增强金蝶协同，不克隆管家婆总账 UI |

当前进度（2026-12-02）：

- [x] S0 文档门禁 + 账套上下文 + 统一单据模型  
- [x] S1–S5 **骨架**：表结构 / 后端 API / 前端工作台与单据页 / 菜单 SQL  
- [x] S2+ **API 实拉取**：采购/销售/库存/调拨报溢损/收付款/其他应收应付 + 主档  
- [x] 请购/开票/费用/盘点：公开 API 无入口 → **本地录入**（工作台已标注）  
- [x] 同步对账：`/base/reconcile` + `GET /api/erp/reconcile`  
- [x] 明细对账列表/CSV：`/api/erp/reconcile/bills` + `/export`  
- [x] 费用本地闭环：费用工作台 → 购销费用/费用分配  
- [x] 审批流：DRAFT→APPROVED→POSTED / VOID（`ErpBillStatus`）  
- [x] S6 仓配/营销工作台（衔接库存单据与经营看板）  
- [x] 部署说明：`docs/deploy-fyl.md`；nginx SPA 回退修正  
- [x] 发版清单：`deploy/release-checklist.md` + `deploy/preflight.ps1`  
- [x] 本机增量 SQL + `mvn compile`（`run-erp-sql-and-compile.ps1`）  
- [x] S2/S3 下推链：请购→订单→采购单→退货；销售订单→销货→退货（`push-down`）  
- [x] S5 勾稽：采购单/销售单过账生成 `erp_arap_bill`（退货取反；作废同步 VOID）  
- [x] 单据录入挂主档：客商/存货/仓库下拉；侧栏补齐采购 8 单 + 收付款 + S7 占位  
- [x] 表关联逆向：`docs/guanjiapo/table-relations.md`（ER + 采购/销售/过账 Mermaid 流程图）  
- [x] 前端流程页：`/base/relations`；单票关联抽屉；过账写库存/往来  
- [x] 进销数量变动＝库存变动：`ErpStockRules`；同步 POSTED 同步写/重写台账  
- [x] 调拨双仓：`warehouse_to_*` 出仓− / 入仓+；盘点按实盘−账面差额过账  
- [x] 收付款核销：`AR_RECEIPT`/`AP_PAYMENT` 按 `ref_bill_no` 更新应收/应付已结  
- [x] S4 双库存说明：`erp_stock_*`（过账）vs `biz_inventory`（看板快照）写入 `table-relations.md`  
- [x] 费用过账分摊：`ErpFeePostingService`（挂采购单号 → 库存成本 amount+）  
- [x] 同步收付款首次核销；H2 `schema-erp.sql`；一键发版 `deploy/build-release.ps1`  
- [x] 工程状态单：`docs/guanjiapo/engineering-status.md`  
- [x] S7 项目/人事/资产：主档 CRUD + 工作台（`erp_project`/`erp_employee`/`erp_asset`）  
- [x] S8 总账/出纳：金蝶衔接页 + `erp_bill.kingdee_voucher_no`  
- [ ] 生产部署联调：上传 jar/dist + 财贸 API

**库脚本**：`add_erp_guanjiapo_reverse_*.sql` + `add_erp_relations_*.sql` + `add_erp_stock_transfer_check_*.sql`
