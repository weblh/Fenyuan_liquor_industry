import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function ProjectWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="项目管理（S7）"
        description="对应管家婆「项目管理」主档能力：项目档案本地维护；可与客商名称关联。酒业经营弱相关单据可后续扩展。"
      />
      <ErpWorkbench
        title="项目工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/project/list', label: '项目档案', hint: 'CRUD' },
          { path: '/base/partner', label: '客商档案' },
          { path: '/base/relations', label: '表关联流程' },
        ]}
      />
    </>
  )
}
