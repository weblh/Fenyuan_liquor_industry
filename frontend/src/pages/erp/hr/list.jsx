import BizCrudPage from '@/components/BizCrudPage'
import { employeeApi } from '@/api/modules/erp'

export default function ErpEmployeeListPage() {
  return (
    <BizCrudPage
      title="员工档案"
      permissions={{ add: 'erp:hr:add', edit: 'erp:hr:edit', delete: 'erp:hr:delete' }}
      api={employeeApi}
      fields={[
        { name: 'empCode', label: '工号', type: 'text' },
        { name: 'empName', label: '姓名', type: 'text', required: true, search: true },
        { name: 'deptName', label: '部门', type: 'text' },
        { name: 'titleName', label: '岗位', type: 'text' },
        { name: 'phone', label: '电话', type: 'text' },
        {
          name: 'status',
          label: '状态',
          type: 'select',
          search: true,
          options: [
            { label: '在职', value: 'ACTIVE' },
            { label: '离职', value: 'LEAVE' },
          ],
        },
        { name: 'hireDate', label: '入职日期', type: 'text' },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
