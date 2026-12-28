import { useRef } from 'react'
import BizCrudPage from '@/components/BizCrudPage'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { commonRemarkApi } from '@/api/modules/erp'

const CATEGORY = '行摘要'

const lineRemarkApi = {
  list: (params) => commonRemarkApi.list({ ...params, category: CATEGORY }),
  detail: (id) => commonRemarkApi.detail(id),
  create: (data) => commonRemarkApi.create({ ...data, category: CATEGORY }),
  update: (id, data) => commonRemarkApi.update(id, { ...data, category: CATEGORY }),
  remove: (ids) => commonRemarkApi.remove(ids),
}

export default function ErpLineRemarkPage() {
  const reloadRef = useRef(null)
  return (
    <BizCrudPage
      title="行摘要"
      permissions={{
        add: 'erp:remark:add',
        edit: 'erp:remark:edit',
        delete: 'erp:remark:delete',
      }}
      api={lineRemarkApi}
      onReady={({ reload }) => { reloadRef.current = reload }}
      toolbarExtra={(
        <ErpMasterSyncButton
          type="remark"
          label="从同步单据提取"
          onDone={() => reloadRef.current?.()}
        />
      )}
      fields={[
        { name: 'remarkCode', label: '编码', type: 'text', width: 100 },
        { name: 'content', label: '行摘要内容', type: 'text', required: true, search: true },
        { name: 'queryCode', label: '查询码', type: 'text', width: 100 },
        { name: 'sort', label: '排序', type: 'number', precision: 0, width: 80 },
        {
          name: 'status',
          label: '状态',
          type: 'select',
          options: [
            { label: '启用', value: 1 },
            { label: '禁用', value: 0 },
          ],
        },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
