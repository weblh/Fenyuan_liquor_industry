import BizCrudPage from '@/components/BizCrudPage'
import { projectApi } from '@/api/modules/erp'

export default function ErpProjectListPage() {
  return (
    <BizCrudPage
      title="项目档案"
      permissions={{ add: 'erp:project:add', edit: 'erp:project:edit', delete: 'erp:project:delete' }}
      api={projectApi}
      fields={[
        { name: 'projectCode', label: '编码', type: 'text' },
        { name: 'projectName', label: '项目名称', type: 'text', required: true, search: true },
        {
          name: 'status',
          label: '状态',
          type: 'select',
          search: true,
          options: [
            { label: '进行中', value: 'OPEN' },
            { label: '已完成', value: 'DONE' },
            { label: '作废', value: 'VOID' },
          ],
        },
        { name: 'ownerName', label: '负责人', type: 'text' },
        { name: 'partnerName', label: '往来单位', type: 'text' },
        { name: 'startDate', label: '开始日期', type: 'text' },
        { name: 'endDate', label: '结束日期', type: 'text', table: false },
        { name: 'budgetAmount', label: '预算', type: 'number' },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
