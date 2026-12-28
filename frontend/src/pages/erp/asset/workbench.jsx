import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function AssetWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="资产管理（S7）"
        description="对应管家婆「资产管理」主档：本地维护资产卡片。折旧/调拨深度流程可后续按业务扩展。"
      />
      <ErpWorkbench
        title="资产工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/asset/list', label: '资产档案', hint: 'CRUD' },
          { path: '/base/warehouse', label: '仓库档案' },
          { path: '/stock/balance', label: 'ERP库存余额' },
          { path: '/base/relations', label: '表关联流程' },
        ]}
      />
    </>
  )
}
