# ERP 表关联关系与流程图（管家婆业务逆向）

账套：`广东汾源酒业有限公司`。方向：录入/同步进 `erp_*`；**不反写**管家婆。  
代码口径：`ErpStockRules`（数量→库存）、`ErpBillSyncFacade`（同步过账副作用）、`GET /api/erp/bills/{id}/relations`（单票关联图）。

---

## 1. 表结构 ER 图（逻辑外键）

```mermaid
erDiagram
    erp_partner ||--o{ erp_bill : "partner_id"
    erp_warehouse ||--o{ erp_bill : "warehouse_id"
    erp_bill ||--|{ erp_bill_line : "bill_id"
    erp_product ||--o{ erp_bill_line : "product_id"
    erp_warehouse ||--o{ erp_bill_line : "warehouse_id"
    erp_bill ||--o| erp_bill : "ref_bill_id 上游"
    erp_bill ||--o{ erp_arap_bill : "ref_bill_type+ref_bill_no"
    erp_partner ||--o{ erp_arap_bill : "partner_id"
    erp_bill ||--o{ erp_stock_ledger : "bill_id"
    erp_product ||--o{ erp_stock_ledger : "product_id"
    erp_warehouse ||--o{ erp_stock_ledger : "warehouse_id"
    erp_product ||--o{ erp_stock_balance : "product_id"
    erp_warehouse ||--o{ erp_stock_balance : "warehouse_id"
    erp_stock_ledger }o--|| erp_stock_balance : "过账汇总"

    erp_partner {
        bigint id PK
        string partner_code
        string partner_name
        string partner_type
    }
    erp_product {
        bigint id PK
        string product_code
        string product_name
    }
    erp_warehouse {
        bigint id PK
        string warehouse_code
        string warehouse_name
    }
    erp_bill {
        bigint id PK
        string bill_no
        string bill_type
        bigint partner_id FK
        bigint warehouse_id FK
        bigint warehouse_to_id FK
        string status
        string source_bill_no
        bigint ref_bill_id FK
        string ref_bill_type
        string ref_bill_no
    }
    erp_bill_line {
        bigint id PK
        bigint bill_id FK
        bigint product_id FK
        bigint warehouse_id FK
        decimal qty
        decimal amount
    }
    erp_arap_bill {
        bigint id PK
        string arap_type
        string bill_no
        bigint partner_id FK
        string ref_bill_type
        string ref_bill_no
        decimal amount
    }
    erp_stock_ledger {
        bigint id PK
        bigint bill_id FK
        bigint product_id FK
        decimal qty_delta
        string direction
        string status
    }
    erp_stock_balance {
        bigint id PK
        bigint product_id FK
        string warehouse_name
        decimal qty
        decimal amount
    }
```

`biz_inventory`（看板快照）与 `erp_stock_*` **并存**：前者=管家婆库存详情同步；后者=进销存单据过账汇总。

---

## 2. 业务总流程（录入 / 同步 → 关联落库）

```mermaid
flowchart TB
    subgraph SRC["数据来源"]
      A1["本地录入采购/销售/库存单"]
      A2["CMCloud 只读同步<br/>ErpBillSyncFacade"]
    end

    subgraph MASTER["主档挂接 ErpMasterLinkService"]
      B1["erp_partner<br/>partner_id"]
      B2["erp_product<br/>product_id"]
      B3["erp_warehouse<br/>warehouse_id"]
    end

    subgraph BILL["统一单据"]
      C1["erp_bill 头"]
      C2["erp_bill_line 行"]
      C3["上下游<br/>ref_bill_id / type / no"]
    end

    subgraph POST["过账副作用 status=POSTED"]
      D1{"ErpStockRules<br/>是否数量变动?"}
      D2["erp_arap_bill<br/>应付/应收勾稽"]
      D3["erp_stock_ledger<br/>台账 ±qty"]
      D4["erp_stock_balance<br/>余额汇总"]
    end

    A1 --> MASTER
    A2 --> MASTER
    MASTER --> C1
    C1 --> C2
    C1 --> C3
    C1 -->|"审核→过账 或 同步即过账"| D1
    D1 -->|"PUR/SALE 进货出货"| D2
    D1 -->|"有数量变动"| D3 --> D4
    D1 -->|"订单/请购/开票/费用"| E0["不改库存"]
```

---

## 3. 采购链路流程图

```mermaid
flowchart LR
    subgraph 主档
      P[erp_partner<br/>供应商]
      W[erp_warehouse]
      G[erp_product]
    end

    R[PUR_REQ<br/>请购] -->|下推 ref| O[PUR_ORDER<br/>采购订单]
    O -->|下推| B[PUR_BILL<br/>采购单]
    E[PUR_EST_IN<br/>估价入库] -->|下推| B
    B -->|下推| RT[PUR_RETURN<br/>采购退货]

    P -.->|partner_id| R
    P -.-> O
    P -.-> B
    P -.-> E
    P -.-> RT
    W -.->|warehouse_id| B
    G -.->|product_id 行| B

    B -->|过账 +qty| ST[(erp_stock_*)]
    E -->|过账 +qty| ST
    RT -->|过账 -qty| ST
    B -->|过账| AP[erp_arap_bill<br/>AP_PAYABLE]
    RT -->|过账金额取反| AP

    O -.->|订单不动库存| X1[库存不变]
    R -.->|请购不动库存| X1
```

---

## 4. 销售链路流程图

```mermaid
flowchart LR
    subgraph 主档
      C[erp_partner<br/>客户]
      W[erp_warehouse]
      G[erp_product]
    end

    SO[SALE_ORDER<br/>销售订单] -->|下推| SB[SALE_BILL<br/>销售单]
    SB -->|下推| SR[SALE_RETURN<br/>销售退货]

    C -.->|partner_id| SO
    C -.-> SB
    C -.-> SR
    W -.-> SB
    G -.->|product_id 行| SB

    SB -->|过账 -qty| ST[(erp_stock_*)]
    SR -->|过账 +qty| ST
    SB -->|过账| AR[erp_arap_bill<br/>AR_RECEIVABLE]
    SR -->|过账金额取反| AR

    SO -.->|订单不动库存| X2[库存不变]
```

---

## 5. 过账时序（一张采购单为例）

```mermaid
sequenceDiagram
    actor U as 操作员/同步
    participant Bill as erp_bill + line
    participant Link as 主档绑定
    participant Arap as erp_arap_bill
    participant Led as erp_stock_ledger
    participant Bal as erp_stock_balance

    U->>Bill: 保存采购单(选供应商/仓/存货)
    Bill->>Link: bind partner/product/warehouse ID
    Link-->>Bill: 回写 *_id + 名称
    U->>Bill: 审核 → 过账 POSTED
    Bill->>Arap: upsert ref_bill_type+no → 应付
    Bill->>Led: 按行写 qty_delta(+)
    Led->>Bal: 按存货+仓库汇总 qty/amount
    Note over Bill,Bal: 作废 POSTED：往来 VOID + 台账冲销回滚余额
```

---

## 6. 调拨 / 盘点 / 收付款

```mermaid
flowchart TB
  subgraph XF["调拨 STOCK_TRANSFER"]
    T1[warehouse_* 出仓] -->|过账 -qty| L1[erp_stock_ledger OUT]
    T2[warehouse_to_* 入仓] -->|过账 +qty| L2[erp_stock_ledger IN]
    L1 --> BAL[(erp_stock_balance)]
    L2 --> BAL
  end

  subgraph PD["盘点 STOCK_CHECK"]
    C1[行 qty = 实盘] --> C2[差额 = 实盘 − 当前余额]
    C2 -->|≠0 过账| L3[erp_stock_ledger ±]
    L3 --> BAL
  end

  subgraph HX["收付款核销"]
    SB[销售单过账] --> AR[AR_RECEIVABLE]
    PB[采购单过账] --> AP[AP_PAYABLE]
    RC[AR_RECEIPT<br/>ref_bill_no] -->|加已结| AR
    PM[AP_PAYMENT<br/>ref_bill_no] -->|加已结| AP
    AR -->|余额0| CL[CLEARED]
    AP -->|余额0| CL
  end

  subgraph FY["费用分摊 TRADE_FEE / PUR_FEE_ALLOC"]
    F1[费用单过账] -->|上游采购单号| F2[按行金额权重]
    F2 -->|qty=0 amount+| BAL
  end
```

库存符号（`ErpStockRules`）：采购单/估价入库/销售退货 **+**；销售单/采购退货/出库报损 **−**；调拨双仓；盘点按差额；费用分摊只加成本金额；订单/请购/开票 **0**。

---

## 7. 键约定（逻辑外键）

| 关系 | 键 |
|------|----|
| 单据→客商 | `erp_bill.partner_id` → `erp_partner.id` |
| 单据→仓库 | `erp_bill.warehouse_id` / `erp_bill_line.warehouse_id` |
| 调拨入仓 | `erp_bill.warehouse_to_id` / `warehouse_to_name` |
| 行→存货 | `erp_bill_line.product_id` → `erp_product.id` |
| 上下游 | `ref_bill_id` + `ref_bill_type` + `ref_bill_no` |
| 往来勾稽 | `erp_arap_bill.ref_bill_type` + `ref_bill_no` = 进销 `bill_type` + `bill_no` |
| 收付款核销 | 收/付款 `ref_bill_no` → 应收/应付 `bill_no` 或进销 `ref_bill_no` |
| 库存台账 | `erp_stock_ledger.bill_id` → `erp_bill.id` |
| 同步幂等 | `erp_bill.bill_type` + `source_bill_no` |

---

## 8. 双库存通道（S4）

| 通道 | 表 | 来源 | 用途 |
|------|-----|------|------|
| ERP 过账库存 | `erp_stock_ledger` / `erp_stock_balance` | 进销存单据过账/同步 POSTED | 与采购/销售勾稽、可重算 |
| 看板快照 | `biz_inventory` | 管家婆「存货库存详情」API/Excel | 经营看板「汾源酒库存」 |

二者**不互相覆盖**；对账时以 ERP 过账链为准核对进销，以看板快照对照管家婆实时仓。

---

## 9. 联调入口

- 流程页：`/base/relations`；单据「关联」抽屉：`GET /api/erp/bills/{id}/relations`
- 库存余额：`/stock/balance`；重算：`POST /api/erp/stock/rebuild`
- SQL：`add_erp_relations_*.sql` + `add_erp_stock_transfer_check_*.sql`
