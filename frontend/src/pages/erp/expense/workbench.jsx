import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function ExpenseWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="费用管理（本地闭环）"
        description="公开 API 无费用入口 → 本地录入。过账时：上游单号填采购单号，费用按行金额权重分摊到库存成本（数量不变）。"
      />
      <ErpWorkbench
        title="费用工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/purchase/trade-fee', label: '购销费用单', hint: '过账分摊成本' },
          { path: '/purchase/fee-alloc', label: '采购费用分配单', hint: '挂采购单号过账' },
          { path: '/purchase/bill', label: '采购单' },
          { path: '/stock/balance', label: 'ERP库存余额' },
          { path: '/base/relations', label: '表关联流程' },
          { path: '/base/reconcile', label: '同步对账' },
        ]}
      />
    </>
  )
}
