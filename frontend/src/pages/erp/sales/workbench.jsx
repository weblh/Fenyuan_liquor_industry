import ErpWorkbench from '../Workbench'

export default function SalesWorkbench() {
  return (
    <ErpWorkbench
      title="销售管理"
      description="销售单据闭环；经营看板仍在「业务管理」"
      items={[
        { path: '/sales/order', label: '销售订单' },
        { path: '/sales/bill', label: '销售单' },
        { path: '/sales/return', label: '销售退货单' },
        { path: '/business/online-sale', label: '在线销售看板' },
        { path: '/business/sales-rank', label: '销售排名' },
      ]}
    />
  )
}
