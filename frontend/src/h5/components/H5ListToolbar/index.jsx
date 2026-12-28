import { Input, Button, Dropdown } from 'antd'
import { MoreOutlined, SearchOutlined } from '@ant-design/icons'

/**
 * 搜索条占满宽；筛选/同步/导入/导出/删除等收入「更多」
 */
export default function H5ListToolbar({
  keyword,
  onKeywordChange,
  onSearch,
  placeholder = '搜索',
  moreItems = [],
  extra,
}) {
  const menuItems = (moreItems || []).map((item) => ({
    key: item.key,
    label: item.label,
    danger: item.danger,
    disabled: item.disabled,
    onClick: item.onClick,
  }))

  return (
    <div className="h5-list-toolbar">
      <div className="h5-search-bar">
        <Input
          allowClear
          value={keyword}
          placeholder={placeholder}
          prefix={<SearchOutlined />}
          onChange={(e) => onKeywordChange?.(e.target.value)}
          onPressEnter={() => onSearch?.()}
        />
      </div>
      <div className="h5-list-toolbar__actions">
        <Button type="primary" onClick={() => onSearch?.()}>
          搜索
        </Button>
        <div style={{ display: 'flex', gap: 8, alignItems: 'center' }}>
          {extra}
          {menuItems.length ? (
            <Dropdown menu={{ items: menuItems }} placement="bottomRight" trigger={['click']}>
              <Button icon={<MoreOutlined />}>更多</Button>
            </Dropdown>
          ) : null}
        </div>
      </div>
    </div>
  )
}
