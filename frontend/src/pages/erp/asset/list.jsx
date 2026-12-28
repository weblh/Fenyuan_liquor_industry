import BizCrudPage from '@/components/BizCrudPage'
import { assetApi } from '@/api/modules/erp'

export default function ErpAssetListPage() {
  return (
    <BizCrudPage
      title="资产档案"
      permissions={{ add: 'erp:asset:add', edit: 'erp:asset:edit', delete: 'erp:asset:delete' }}
      api={assetApi}
      fields={[
        { name: 'assetCode', label: '编码', type: 'text' },
        { name: 'assetName', label: '资产名称', type: 'text', required: true, search: true },
        { name: 'category', label: '类别', type: 'text' },
        { name: 'warehouseName', label: '存放位置', type: 'text' },
        { name: 'qty', label: '数量', type: 'number' },
        { name: 'originalValue', label: '原值', type: 'number' },
        {
          name: 'status',
          label: '状态',
          type: 'select',
          search: true,
          options: [
            { label: '在用', value: 'IN_USE' },
            { label: '闲置', value: 'IDLE' },
            { label: '报废', value: 'SCRAP' },
          ],
        },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
