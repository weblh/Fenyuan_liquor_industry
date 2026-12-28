import H5BizListPage from '@/h5/components/H5BizCrud/ListPage'
import H5BizFormPage from '@/h5/components/H5BizCrud/FormPage'
import H5BizDetailPage from '@/h5/components/H5BizCrud/DetailPage'
import { productApi } from '@/api/modules/erp'

const FIELDS = [
  { name: 'productCode', label: '编码', type: 'text' },
  { name: 'productName', label: '名称', type: 'text', required: true, search: true, primary: true },
  { name: 'spec', label: '规格', type: 'text' },
  { name: 'unit', label: '单位', type: 'text' },
  { name: 'remark', label: '备注', type: 'textarea', card: false },
]

const PERMS = {
  add: 'erp:product:add',
  edit: 'erp:product:edit',
  delete: 'erp:product:delete',
}

export function H5ProductList() {
  return (
    <H5BizListPage
      title="存货档案"
      api={productApi}
      fields={FIELDS}
      permissions={PERMS}
      primaryField="productName"
    />
  )
}

export function H5ProductForm() {
  return <H5BizFormPage title="存货档案" api={productApi} fields={FIELDS} />
}

export function H5ProductDetail() {
  return (
    <H5BizDetailPage title="存货档案" api={productApi} fields={FIELDS} listPath="/h5/base/product" />
  )
}
