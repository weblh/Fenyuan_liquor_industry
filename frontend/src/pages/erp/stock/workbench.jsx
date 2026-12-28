import ErpWorkbench from '../Workbench'

export default function StockWorkbench() {
  return (
    <ErpWorkbench
      title="库存单据"
      description="出入库/调拨双仓/盘点差额过账写 erp_stock_*；看板快照 biz_inventory 另通道"
      items={[
        { path: '/stock/in', label: '其它入库单' },
        { path: '/stock/out', label: '其它出库单' },
        { path: '/stock/transfer', label: '调拨单', hint: '出仓− / 入仓+' },
        { path: '/stock/gain', label: '报溢单' },
        { path: '/stock/loss', label: '报损单' },
        { path: '/stock/check', label: '盘点单', hint: '实盘−账面·本地' },
        { path: '/stock/balance', label: 'ERP库存余额', hint: '过账汇总' },
        { path: '/base/relations', label: '表关联流程' },
        { path: '/business/inventory', label: '看板库存快照' },
      ]}
    />
  )
}
