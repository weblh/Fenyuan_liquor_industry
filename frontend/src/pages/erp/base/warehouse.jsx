import { useRef } from 'react'
import BizCrudPage from '@/components/BizCrudPage'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { warehouseApi } from '@/api/modules/erp'

export default function ErpWarehousePage() {
  const reloadRef = useRef(null)
  return (
    <BizCrudPage
      title="仓库档案"
      permissions={{
        add: 'erp:warehouse:add',
        edit: 'erp:warehouse:edit',
        delete: 'erp:warehouse:delete',
      }}
      api={warehouseApi}
      onReady={({ reload }) => { reloadRef.current = reload }}
      toolbarExtra={(
        <ErpMasterSyncButton type="warehouse" onDone={() => reloadRef.current?.()} />
      )}
      fields={[
        { name: 'warehouseCode', label: '编码', type: 'text' },
        { name: 'warehouseName', label: '名称', type: 'text', required: true, search: true },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
