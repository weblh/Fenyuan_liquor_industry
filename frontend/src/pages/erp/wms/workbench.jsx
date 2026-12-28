import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function WmsWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="仓配管理"
        description="出入库/调拨可只读同步；调拨双仓过账；盘点按实盘−账面。ERP 余额与看板快照双通道。"
      />
      <ErpWorkbench
        title="仓配工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/stock/workbench', label: '库存单据中心' },
          { path: '/stock/in', label: '其它入库' },
          { path: '/stock/out', label: '其它出库' },
          { path: '/stock/transfer', label: '调拨单', hint: '出仓−/入仓+' },
          { path: '/stock/gain', label: '报溢单' },
          { path: '/stock/loss', label: '报损单' },
          { path: '/stock/check', label: '盘点单', hint: '实盘差额' },
          { path: '/stock/balance', label: 'ERP库存余额' },
          { path: '/base/warehouse', label: '仓库档案' },
          { path: '/base/relations', label: '表关联流程' },
          { path: '/business/inventory', label: '看板库存快照' },
          { path: '/base/reconcile', label: '同步对账' },
        ]}
      />
    </>
  )
}
