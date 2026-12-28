# 管家婆整体逆向 — 开工条件清单

> 规则：`docs/guanjiapo-reverse-rules.md`  
> 确认纪要：`docs/guanjiapo/CONFIRMATION.md`（2026-12-02 已签）

状态：`[ ]` 未满足 / `[x]` 已满足 / `[~]` 部分满足

---

## A. 授权与环境

- [x] A1. 合法授权管家婆云财贸账号（公司操作员登录可用）
- [x] A2. 账套：`广东汾源酒业有限公司`（云主体：`临汾市航韵酒业有限公司`）
- [~] A3. 可导出关键报表（销售/库存已具备；采购导出随阶段验证）
- [x] A4. 通道：**CMCloud API 为主**（`api-mode`/`api-base-url`）；Excel 仅应急
- [x] A5. FYL 库 `Fenyuan_liquor_industry` / `fenyuan_liquor_industry`
- [x] A6. 禁止项已知悉（不反编译、不破解、不未授权连库、不反写）

---

## B. 业务口径

- [x] B1. 范围：全工程分期；近端执行 P0+P1，远端 P2+P3 全覆盖
- [x] B2. 仓库：默认仍 `门店前厅`/`后库`（`BizErpRules`）；扩展仓另开确认
- [x] B3. 在线客户别名沿用 `BizErpRules`
- [x] B4. 产品口径沿用 `BizErpRules`，全量逆向中可增补
- [x] B5. 期间：单据保留业务期间字段；会计期间不替代金蝶
- [x] B6. 采购 8 单全部纳入（顺序见 CONFIRMATION）
- [x] B7. 金蝶职责不变：管家婆不同步生成金蝶凭证
- [x] B8. **禁止反写**管家婆

---

## C. 现状基线

- [x] C1. CMCloud 同步链路与业务看板已存在
- [x] C2. 规则文档已确认

---

## D. 文档产物

- [x] D1. 规则：`docs/guanjiapo-reverse-rules.md`
- [x] D2. 本条件清单
- [x] D3. 模块总映射：`docs/guanjiapo/module-map.md`
- [x] D4. P0/P1 明细映射：`docs/guanjiapo/p0-p1-mapping.md`
- [x] D5. Cursor 规则：`.cursor/rules/guanjiapo-reverse.mdc`
- [x] D6. 确认纪要：`docs/guanjiapo/CONFIRMATION.md`
- [x] D7. 全量分期：`docs/guanjiapo/roadmap.md`

---

## E. 门禁

**已开启** — 允许按 `roadmap.md` 编码；禁止反写与破解。

操作员上下文（不含口令）：主体 `临汾市航韵酒业有限公司` / 账套 `广东汾源酒业有限公司` / 操作员 `00002`
