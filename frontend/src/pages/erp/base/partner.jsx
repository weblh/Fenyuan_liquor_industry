import { useRef } from 'react'
import BizCrudPage from '@/components/BizCrudPage'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { partnerApi } from '@/api/modules/erp'

export default function ErpPartnerPage() {
  const reloadRef = useRef(null)
  return (
    <BizCrudPage
      title="客商档案"
      permissions={{
        add: 'erp:partner:add',
        edit: 'erp:partner:edit',
        delete: 'erp:partner:delete',
      }}
      api={partnerApi}
      onReady={({ reload }) => { reloadRef.current = reload }}
      toolbarExtra={(
        <ErpMasterSyncButton type="partner" onDone={() => reloadRef.current?.()} />
      )}
      fields={[
        { name: 'partnerCode', label: '编码', type: 'text' },
        { name: 'partnerName', label: '名称', type: 'text', required: true, search: true },
        {
          name: 'partnerType',
          label: '类型',
          type: 'select',
          search: true,
          options: [
            { label: '客户', value: 'CUSTOMER' },
            { label: '供应商', value: 'SUPPLIER' },
            { label: '两者', value: 'BOTH' },
          ],
        },
        { name: 'contactName', label: '联系人', type: 'text' },
        { name: 'phone', label: '电话', type: 'text' },
        { name: 'province', label: '省份', type: 'text' },
        { name: 'address', label: '地址', type: 'text', table: false },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
