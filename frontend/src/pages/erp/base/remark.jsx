import { useRef } from 'react'
import BizCrudPage from '@/components/BizCrudPage'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { commonRemarkApi } from '@/api/modules/erp'

/** 单据头「常用摘要」，不含行摘要 */
const HEADER_CATEGORIES = ['常用批示语', '凭证摘要']

const headerRemarkApi = {
  list: (params) => commonRemarkApi.list({
    ...params,
    excludeCategory: params?.category ? undefined : '行摘要',
  }),
  detail: (id) => commonRemarkApi.detail(id),
  create: (data) => commonRemarkApi.create({
    ...data,
    category: data.category || '常用批示语',
  }),
  update: (id, data) => commonRemarkApi.update(id, data),
  remove: (ids) => commonRemarkApi.remove(ids),
}

export default function ErpCommonRemarkPage() {
  const reloadRef = useRef(null)
  return (
    <BizCrudPage
      title="常用摘要"
      permissions={{
        add: 'erp:remark:add',
        edit: 'erp:remark:edit',
        delete: 'erp:remark:delete',
      }}
      api={headerRemarkApi}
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
        { name: 'content', label: '摘要内容', type: 'text', required: true, search: true },
        { name: 'queryCode', label: '查询码', type: 'text', width: 100 },
        {
          name: 'category',
          label: '摘要类别',
          type: 'select',
          search: true,
          options: HEADER_CATEGORIES.map((c) => ({ label: c, value: c })),
        },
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
