import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function MarketingWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="营销管理"
        description="衔接现有经营看板：价格对比、客户开发、在线/异地销售与排名。数据主要来自管家婆销售同步。"
      />
      <ErpWorkbench
        title="营销工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/business/price-compare', label: '酒类价格对比' },
          { path: '/business/customer-dev', label: '客户开发' },
          { path: '/business/customer-maintain', label: '客户维护监管' },
          { path: '/business/online-sale', label: '在线销售' },
          { path: '/business/offsite-sales', label: '异地销售' },
          { path: '/business/sales-rank', label: '销售排名' },
          { path: '/business/product-structure', label: '产品结构' },
          { path: '/sales/workbench', label: '销售单据' },
          { path: '/business/cmcloud-sync', label: '管家婆同步' },
        ]}
      />
    </>
  )
}
