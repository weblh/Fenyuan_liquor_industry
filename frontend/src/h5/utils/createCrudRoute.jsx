import H5BizListPage from '@/h5/components/H5BizCrud/ListPage'
import H5BizFormPage from '@/h5/components/H5BizCrud/FormPage'
import H5BizDetailPage from '@/h5/components/H5BizCrud/DetailPage'

/** 生成标准 H5 CRUD 路由项（列表 + form + detail） */
export function createH5CrudRoute({
  path,
  title,
  api,
  fields,
  permissions = {},
  primaryField,
  rowKey = 'id',
}) {
  return {
    path,
    title,
    h5Element: (
      <H5BizListPage
        title={title}
        api={api}
        fields={fields}
        permissions={permissions}
        primaryField={primaryField}
        rowKey={rowKey}
      />
    ),
    formElement: <H5BizFormPage title={title} api={api} fields={fields} rowKey={rowKey} />,
    detailElement: (
      <H5BizDetailPage
        title={title}
        api={api}
        fields={fields}
        rowKey={rowKey}
        listPath={`/h5/${path}`}
      />
    ),
  }
}
