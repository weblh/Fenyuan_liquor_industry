# 发版检查清单（管家婆逆向后）

快速命令：

```powershell
# 推荐：一键 SQL + jar + 前端 dist
powershell -ExecutionPolicy Bypass -File .\deploy\build-release.ps1

# 或分步：
powershell -ExecutionPolicy Bypass -File .\deploy\preflight.ps1
powershell -ExecutionPolicy Bypass -File .\deploy\run-erp-sql-and-compile.ps1
cd frontend; npm run build
```

详细步骤见 [`docs/deploy-fyl.md`](../docs/deploy-fyl.md)。

## A. 本机准备

- [ ] 已跑 `deploy\preflight.ps1`，关键路径齐全
- [ ] 执行 `deploy\run-erp-sql-and-compile.ps1`（增量菜单 + compile）
- [ ] 生产库已执行（按需，脚本会尝试本机库；生产需手工确认）：
  - `backend/sql/add_erp_guanjiapo_reverse_20261202.sql`
  - `backend/sql/add_erp_stock_extra_20261202.sql`
  - `backend/sql/add_erp_reconcile_expense_20261202.sql`
  - `backend/sql/update_wms_marketing_menu_20261202.sql`
- [ ] `application-prod.yml`：`write-back-enabled: false`，账套名正确
- [ ] 前端 `npm run build` 成功，`frontend/dist/index.html` 存在
- [ ] 后端 `mvn -DskipTests package`，`backend/target/admin.jar` 存在

## B. 上传腾讯云（gdcsr.cc /fyl）

- [ ] `admin.jar` → `/www/wwwroot/fyl/backend/`
- [ ] `frontend/dist/*` → `/www/wwwroot/fyl/frontend/`（不要多套一层 dist）
- [ ] 宝塔 Java 项目：端口 `6001`，参数 `--spring.profiles.active=prod`
- [ ] 站点 Nginx 已并入最新 `deploy/nginx-gdcsr-fyl.conf` 静态段并重载

## C. 冒烟

- [ ] https://gdcsr.cc/fyl/login 可登录
- [ ] 侧栏可见：基础资料 / 采购 / 销售 / 库存 / 往来 / 仓配 / 营销 / 费用
- [ ] 深链刷新不 404（如 `/fyl/purchase/order`）
- [ ] `/fyl/api` 正常（登录后菜单加载）
- [ ] 同步对账页可开；若办公机有财贸 API，可测「仅同步 ERP 单据」
- [ ] 任选一张本地单据：草稿 → 审核 → 过账（不写回管家婆）

## D. 回滚要点

- 保留上一版 `admin.jar` 与前端目录备份
- Nginx 改动前后各留一份站点配置副本
- 菜单 SQL 失败时前端仍靠 `Sidebar` 的 `ERP_ENSURE_MENUS` 兜底展示仓配/营销/费用
