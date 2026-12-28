import { useLocation, useNavigate } from 'react-router-dom'
import { getH5Tabs } from '@/h5/config/tabs'

export default function H5TabBar({ hideChat = true }) {
  const navigate = useNavigate()
  const location = useLocation()
  const tabs = getH5Tabs({ hideChat })

  return (
    <nav className="h5-tabbar" aria-label="底部导航">
      {tabs.map((tab) => {
        const Icon = tab.icon
        const active =
          location.pathname === tab.path || location.pathname.startsWith(`${tab.path}/`)
        return (
          <button
            key={tab.key}
            type="button"
            className={`h5-tabbar__item${active ? ' is-active' : ''}`}
            onClick={() => navigate(tab.path)}
          >
            <span className="h5-tabbar__icon">
              <Icon />
            </span>
            <span>{tab.label}</span>
          </button>
        )
      })}
    </nav>
  )
}
