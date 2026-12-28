import H5BizListPage from '@/h5/components/H5BizCrud/ListPage'
import H5BizFormPage from '@/h5/components/H5BizCrud/FormPage'
import H5BizDetailPage from '@/h5/components/H5BizCrud/DetailPage'
import { partnerApi } from '@/api/modules/erp'

const FIELDS = [
  { name: 'partnerCode', label: '编码', type: 'text', primary: true },
  { name: 'partnerName', label: '名称', type: 'text', required: true, search: true },
  {
    name: 'partnerType',
    label: '类型',
    type: 'select',
    tag: true,
    tagColorMap: { CUSTOMER: 'blue', SUPPLIER: 'green', BOTH: 'purple' },
    options: [
      { label: '客户', value: 'CUSTOMER' },
      { label: '供应商', value: 'SUPPLIER' },
      { label: '两者', value: 'BOTH' },
    ],
  },
  { name: 'contactName', label: '联系人', type: 'text' },
  { name: 'phone', label: '电话', type: 'text' },
  { name: 'province', label: '省份', type: 'text' },
  { name: 'address', label: '地址', type: 'text', card: false },
  { name: 'remark', label: '备注', type: 'textarea', card: false },
]

const PERMS = {
  add: 'erp:partner:add',
  edit: 'erp:partner:edit',
  delete: 'erp:partner:delete',
}

export function H5PartnerList() {
  return (
    <H5BizListPage
      title="客商档案"
      api={partnerApi}
      fields={FIELDS}
      permissions={PERMS}
      primaryField="partnerName"
    />
  )
}

export function H5PartnerForm() {
  return <H5BizFormPage title="客商档案" api={partnerApi} fields={FIELDS} />
}

export function H5PartnerDetail() {
  return (
    <H5BizDetailPage title="客商档案" api={partnerApi} fields={FIELDS} listPath="/h5/base/partner" />
  )
}
