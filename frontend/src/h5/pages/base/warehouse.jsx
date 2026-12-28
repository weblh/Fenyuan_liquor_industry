import H5BizListPage from '@/h5/components/H5BizCrud/ListPage'
import H5BizFormPage from '@/h5/components/H5BizCrud/FormPage'
import H5BizDetailPage from '@/h5/components/H5BizCrud/DetailPage'
import { warehouseApi } from '@/api/modules/erp'

const FIELDS = [
  { name: 'warehouseCode', label: '编码', type: 'text' },
  { name: 'warehouseName', label: '名称', type: 'text', required: true, search: true, primary: true },
  { name: 'remark', label: '备注', type: 'textarea', card: false },
]

const PERMS = {
  add: 'erp:warehouse:add',
  edit: 'erp:warehouse:edit',
  delete: 'erp:warehouse:delete',
}

export function H5WarehouseList() {
  return (
    <H5BizListPage
      title="仓库档案"
      api={warehouseApi}
      fields={FIELDS}
      permissions={PERMS}
      primaryField="warehouseName"
    />
  )
}

export function H5WarehouseForm() {
  return <H5BizFormPage title="仓库档案" api={warehouseApi} fields={FIELDS} />
}

export function H5WarehouseDetail() {
  return (
    <H5BizDetailPage
      title="仓库档案"
      api={warehouseApi}
      fields={FIELDS}
      listPath="/h5/base/warehouse"
    />
  )
}
