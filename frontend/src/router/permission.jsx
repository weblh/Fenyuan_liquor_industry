import { useEffect, useState } from 'react'
import { Navigate, useLocation, useNavigate } from 'react-router-dom'
import { useDispatch, useSelector } from 'react-redux'
import { Spin } from 'antd'
import { fetchUserInfo, clearUser } from '@/store/modules/user'
import { setMenus, setPermissions } from '@/store/modules/permission'
import { getToken } from '@/utils/storage'
import { h5LoginPath, isH5Path } from '@/h5/utils/path'

/**
 * 路由守卫：无 token 跳登录；有 token 拉取用户信息与菜单
 * H5 路径跳 /h5/login，PC 仍跳 /login
 */
export default function AuthGuard({ children }) {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const location = useLocation()
  const token = useSelector((s) => s.user.token) || getToken()
  const userInfo = useSelector((s) => s.user.userInfo)
  const menus = useSelector((s) => s.user.menus)
  const permissions = useSelector((s) => s.user.permissions)
  const [ready, setReady] = useState(!!userInfo)
  const loginPath = isH5Path(location.pathname)
    ? h5LoginPath(`${location.pathname}${location.search || ''}`)
    : `/login?redirect=${encodeURIComponent(`${location.pathname}${location.search || ''}`)}`

  useEffect(() => {
    if (!token) {
      setReady(false)
      return
    }
    if (userInfo) {
      dispatch(setMenus(menus))
      dispatch(setPermissions(permissions))
      setReady(true)
      return
    }
    let cancelled = false
    ;(async () => {
      try {
        const result = await dispatch(fetchUserInfo()).unwrap()
        if (!cancelled) {
          dispatch(setMenus(result.menus))
          dispatch(setPermissions(result.permissions))
          setReady(true)
        }
      } catch {
        if (!cancelled) {
          dispatch(clearUser())
          navigate(loginPath, { replace: true })
        }
      }
    })()
    return () => {
      cancelled = true
    }
  }, [token])

  if (!token) {
    return <Navigate to={loginPath} replace />
  }

  if (!ready) {
    return (
      <div style={{ height: '100vh', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
        <Spin size="large" tip="加载用户信息..." />
      </div>
    )
  }

  return children
}
