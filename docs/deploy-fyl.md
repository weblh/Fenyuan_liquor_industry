# 汾源系统 `/fyl` 部署清单（gdcsr.cc）

## 1. 本机构建

```powershell
cd D:\E\project\Fenyuan_liquor_industry

# 发版前文件预检（不连库）
powershell -ExecutionPolicy Bypass -File .\deploy\preflight.ps1

# 菜单 SQL + 后端编译（ERP 逆向增量）
powershell -ExecutionPolicy Bypass -File .\deploy\run-erp-sql-and-compile.ps1

# 后端打包
cd backend
..\tools\apache-maven-3.9.6\bin\mvn.cmd -DskipTests package
# 产物一般在 backend\target\admin.jar（以实际 pom 为准）

# 前端
cd ..\frontend
npm install
npm run build
# 产物：frontend\dist\
```

## 2. 服务器目录

| 路径 | 内容 |
|------|------|
| `/www/wwwroot/fyl/backend/` | `admin.jar` + 配置/日志 |
| `/www/wwwroot/fyl/frontend/` | `dist` 内文件（含 `index.html`） |

## 3. 后端启动

- 端口：`6001`
- Profile：`--spring.profiles.active=prod`
- 确认 `cmcloud`：
  - `write-back-enabled: false`
  - `account-set-name: 广东汾源酒业有限公司`
  - `api-base-url` 指向本机已登录的财贸 API（若同步在服务器跑，需服务器能访问 API 或改在办公机同步）

## 4. Nginx

将 `deploy/nginx-gdcsr-fyl.conf` 中「前端静态」段并入宝塔站点 `gdcsr.cc` 配置（放在 `/fyl/api/` 反代之后），然后重载 Nginx。

- 登录：https://gdcsr.cc/fyl/login  
- API：`/fyl/api/*` → `127.0.0.1:6001/api/*`

## 5. 上线后核对

1. 登录 admin，确认侧栏出现：基础资料 / 采购 / 销售 / 库存 / 往来 / 仓配 / 营销 / 费用  
2. 打开 **同步对账**，执行 **管家婆同步 → 仅同步 ERP 单据**（需财贸 API 可达）  
3. 任选采购订单/销售单做审核→过账  
4. 对账页导出 CSV  

## 6. 注意

- 口令不入库；口令只留在本机管家婆客户端。  
- 禁止反写管家婆。  
- 若生产库尚未执行 ERP 表脚本：先跑 `backend/sql/add_erp_guanjiapo_reverse_20261202.sql` 等增量 SQL。
