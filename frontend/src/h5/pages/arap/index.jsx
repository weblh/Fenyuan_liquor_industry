import { useMemo } from 'react'
import { useLocation } from 'react-router-dom'
import { ARAP_LABELS, ARAP_TYPE_BY_PATH, arapApi } from '@/api/modules/erp'
import H5BizListPage from '@/h5/components/H5BizCrud/ListPage'
import H5BizFormPage from '@/h5/components/H5BizCrud/FormPage'
import H5BizDetailPage from '@/h5/components/H5BizCrud/DetailPage'
import { h5ListPath, h5ToPcPath } from '@/h5/utils/routePath'

const FIELDS = [
  { name: 'billNo', label: '单号', type: 'text', search: true, primary: true },
  { name: 'billDate', label: '日期', type: 'text', required: true },
  { name: 'partnerName', label: '往来单位', type: 'text', required: true, search: true },
  { name: 'amount', label: '金额', type: 'number', required: true },
  { name: 'settledAmount', label: '已结', type: 'number' },
  { name: 'balanceAmount', label: '余额', type: 'number', form: false },
  {
    name: 'status',
    label: '状态',
    type: 'select',
    tag: true,
    tagColorMap: { OPEN: 'orange', PART: 'blue', CLEARED: 'green', VOID: 'default' },
    search: true,
    options: [
      { label: '未结', value: 'OPEN' },
      { label: '部分', value: 'PART' },
      { label: '已清', value: 'CLEARED' },
      { label: '作废', value: 'VOID' },
    ],
  },
  { name: 'refBillType', label: '勾稽单据类型', type: 'text', card: false },
  { name: 'refBillNo', label: '勾稽单号', type: 'text', card: false },
  { name: 'remark', label: '备注', type: 'textarea', card: false },
]

const PERMS = {
  add: 'erp:arap:add',
  edit: 'erp:arap:edit',
  delete: 'erp:arap:delete',
}

function useArapMeta() {
  const location = useLocation()
  const listPath = h5ListPath(location.pathname)
  const pcPath = h5ToPcPath(listPath)
  const arapType = ARAP_TYPE_BY_PATH[pcPath] || 'AR_RECEIVABLE'
  const title = ARAP_LABELS[arapType] || arapType
  const api = useMemo(
    () => ({
      list: (params) => arapApi.list({ ...params, arapType }),
      detail: (id) => arapApi.detail(id),
      create: (data) => arapApi.create({ ...data, arapType }),
      update: (id, data) => arapApi.update(id, { ...data, arapType }),
      remove: arapApi.remove,
    }),
    [arapType],
  )
  return { listPath, arapType, title, api }
}

export function H5ArapList() {
  const { title, api } = useArapMeta()
  return (
    <H5BizListPage
      title={title}
      api={api}
      fields={FIELDS}
      permissions={PERMS}
      primaryField="billNo"
    />
  )
}

export function H5ArapForm() {
  const { title, api } = useArapMeta()
  return <H5BizFormPage title={title} api={api} fields={FIELDS} />
}

export function H5ArapDetail() {
  const { title, api, listPath } = useArapMeta()
  return <H5BizDetailPage title={title} api={api} fields={FIELDS} listPath={listPath} />
}

export function arapRoute(path, title) {
  return {
    path,
    title,
    h5Element: <H5ArapList />,
    formElement: <H5ArapForm />,
    detailElement: <H5ArapDetail />,
  }
}
