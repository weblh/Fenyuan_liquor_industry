import * as Icons from '@ant-design/icons'
import { AppstoreOutlined } from '@ant-design/icons'
import { useNavigate } from 'react-router-dom'
import { toH5BizPath } from '@/h5/utils/path'

function resolveIcon(name) {
  if (!name) return AppstoreOutlined
  return Icons[name] || AppstoreOutlined
}

export default function H5BizGrid({ items = [], emptyText = '暂无可用入口' }) {
  const navigate = useNavigate()

  if (!items.length) {
    return <div className="h5-empty-tip">{emptyText}</div>
  }

  return (
    <div className="h5-biz-grid">
      {items.map((item) => {
        const Icon = resolveIcon(item.icon)
        return (
          <button
            key={item.path || item.id}
            type="button"
            className="h5-biz-grid__item"
            onClick={() => navigate(toH5BizPath(item.path), { state: { tabTitle: item.name } })}
          >
            <span className="h5-biz-grid__icon">
              <Icon />
            </span>
            <span className="h5-biz-grid__name">{item.name}</span>
          </button>
        )
      })}
    </div>
  )
}
