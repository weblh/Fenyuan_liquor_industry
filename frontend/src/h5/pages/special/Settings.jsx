import { useNavigate } from 'react-router-dom'
import { toH5BizPath } from '@/h5/utils/path'

const LINKS = [
  { name: '参数配置', path: '/system/config' },
  { name: '用户管理', path: '/system/user' },
  { name: '角色管理', path: '/system/role' },
  { name: '部门管理', path: '/system/dept' },
  { name: '菜单管理', path: '/system/menu' },
  { name: '字典管理', path: '/system/dict' },
  { name: '操作日志', path: '/log/oper' },
  { name: '登录日志', path: '/log/login' },
]

export default function H5SettingsPage() {
  const navigate = useNavigate()
  return (
    <div className="h5-page">
      <h2 className="h5-section-title">设置</h2>
      {LINKS.map((item) => (
        <button
          key={item.path}
          type="button"
          className="h5-list-card"
          style={{ width: '100%', textAlign: 'left', cursor: 'pointer' }}
          onClick={() => navigate(toH5BizPath(item.path), { state: { tabTitle: item.name } })}
        >
          <h3 className="h5-list-card__title">{item.name}</h3>
        </button>
      ))}
    </div>
  )
}
