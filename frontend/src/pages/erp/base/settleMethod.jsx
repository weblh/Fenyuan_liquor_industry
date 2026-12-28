import BizCrudPage from '@/components/BizCrudPage'
import { settleMethodApi } from '@/api/modules/erp'

export default function ErpSettleMethodPage() {
  return (
    <BizCrudPage
      title="结算方式"
      permissions={{
        add: 'erp:settle:add',
        edit: 'erp:settle:edit',
        delete: 'erp:settle:delete',
      }}
      api={settleMethodApi}
      fields={[
        { name: 'methodCode', label: '编码', type: 'text' },
        { name: 'methodName', label: '名称', type: 'text', required: true, search: true },
        { name: 'mnemonic', label: '助记码', type: 'text' },
        {
          name: 'status',
          label: '状态',
          type: 'select',
          options: [
            { label: '启用', value: 1 },
            { label: '停用', value: 0 },
          ],
        },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
