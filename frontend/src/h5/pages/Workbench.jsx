import H5BizGrid from '@/h5/components/H5BizGrid'

/** H5 模块工作台：宫格跳转子业务 */
export default function H5Workbench({ title, description, items = [] }) {
  const gridItems = items.map((item) => ({
    path: item.path,
    name: item.label,
    icon: item.icon || 'AppstoreOutlined',
  }))

  return (
    <div className="h5-page">
      <h2 className="h5-section-title">{title}</h2>
      {description ? (
        <p style={{ margin: '0 0 12px', fontSize: 13, color: 'var(--h5-color-text-secondary)' }}>
          {description}
        </p>
      ) : null}
      <H5BizGrid items={gridItems} emptyText="暂无入口" />
    </div>
  )
}

export function workbenchRoute(path, title, items, description) {
  return {
    path,
    title,
    h5Element: <H5Workbench title={title} description={description} items={items} />,
  }
}
