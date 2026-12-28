import { Alert } from 'antd'
import ErpWorkbench from '../Workbench'

export default function HrWorkbench() {
  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="人事管理（S7）"
        description="对应管家婆「人事管理」员工主档：本地维护工号/部门/岗位。考勤薪酬等深度单据可按业务再扩展。"
      />
      <ErpWorkbench
        title="人事工作台"
        description="账套：广东汾源酒业有限公司"
        items={[
          { path: '/hr/list', label: '员工档案', hint: 'CRUD' },
          { path: '/system/dept', label: '系统部门' },
          { path: '/base/relations', label: '表关联流程' },
        ]}
      />
    </>
  )
}
