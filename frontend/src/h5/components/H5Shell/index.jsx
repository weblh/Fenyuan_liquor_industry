import { useEffect, useMemo } from 'react'
import { ConfigProvider, App as AntApp } from 'antd'
import zhCN from 'antd/locale/zh_CN'
import { Outlet, useLocation, useMatches } from 'react-router-dom'
import { h5AntdTheme } from '@/h5/theme'
import { getH5TabRootPaths } from '@/h5/config/tabs'
import H5Header from '@/h5/components/H5Header'
import H5TabBar from '@/h5/components/H5TabBar'
import '@/h5/styles/h5-app.css'

const HIDE_CHAT = true

export default function H5Shell() {
  const location = useLocation()
  const matches = useMatches()
  const tabRoots = useMemo(() => getH5TabRootPaths({ hideChat: HIDE_CHAT }), [])
  const isTabRoot = tabRoots.includes(location.pathname)

  const routeHandle = [...matches].reverse().find((m) => m.handle)?.handle || {}
  const stateTitle = location.state?.tabTitle
  const title = stateTitle || routeHandle.title || '汾源酒业'
  const showBack = routeHandle.showBack ?? !isTabRoot
  const hideHeader = !!routeHandle.hideHeader

  useEffect(() => {
    document.documentElement.setAttribute('data-app', 'h5')
    return () => {
      document.documentElement.removeAttribute('data-app')
    }
  }, [])

  return (
    <ConfigProvider locale={zhCN} theme={h5AntdTheme}>
      <AntApp>
        <div className={`h5-shell${isTabRoot ? ' h5-shell--with-tabbar' : ''}`}>
          {!hideHeader && <H5Header title={title} showBack={showBack} />}
          <main className="h5-content">
            <Outlet />
          </main>
          {isTabRoot ? <H5TabBar hideChat={HIDE_CHAT} /> : null}
        </div>
      </AntApp>
    </ConfigProvider>
  )
}
