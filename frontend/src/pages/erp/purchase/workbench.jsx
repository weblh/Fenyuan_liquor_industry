import ErpWorkbench from '../Workbench'

export default function PurchaseWorkbench() {
  return (
    <ErpWorkbench
      title="采购管理"
      description="对应管家婆采购模块中区单据；账套：广东汾源酒业有限公司"
      items={[
        { path: '/purchase/req', label: '请购单', hint: 'API未开放·本地录入' },
        { path: '/purchase/order', label: '采购订单' },
        { path: '/purchase/est-in', label: '估价入库单' },
        { path: '/purchase/bill', label: '采购单' },
        { path: '/purchase/return', label: '采购退货单' },
        { path: '/purchase/invoice', label: '采购开票', hint: 'API未开放·本地录入' },
        { path: '/purchase/trade-fee', label: '购销费用单', hint: 'API未开放·本地录入' },
        { path: '/purchase/fee-alloc', label: '采购费用分配单', hint: 'API未开放·本地录入' },
      ]}
    />
  )
}
