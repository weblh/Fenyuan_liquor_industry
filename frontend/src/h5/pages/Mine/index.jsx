import { Button, Modal, message } from 'antd'
import { useDispatch, useSelector } from 'react-redux'
import { useNavigate } from 'react-router-dom'
import { logout } from '@/store/modules/user'

export default function H5MinePage() {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const userInfo = useSelector((s) => s.user.userInfo)
  const roles = useSelector((s) => s.user.roles)

  const nick =
    userInfo?.nickname || userInfo?.nickName || userInfo?.realName || userInfo?.username || '用户'
  const username = userInfo?.username || userInfo?.userName || '—'
  const dept =
    userInfo?.deptName ||
    userInfo?.dept?.deptName ||
    userInfo?.departmentName ||
    '—'
  const dingtalkUserId =
    userInfo?.dingtalkUserId || userInfo?.dingUserId || userInfo?.ddUserId || '—'
  const roleText = Array.isArray(roles) && roles.length
    ? roles.map((r) => (typeof r === 'string' ? r : r.roleName || r.name)).join('、')
    : userInfo?.roleName || '—'

  const onLogout = () => {
    Modal.confirm({
      title: '确认退出登录？',
      okText: '退出',
      cancelText: '取消',
      onOk: async () => {
        await dispatch(logout())
        message.success('已退出')
        navigate('/h5/login', { replace: true })
      },
    })
  }

  return (
    <div className="h5-page">
      <div className="h5-mine-card">
        <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
          <div className="h5-mine-avatar">{String(nick).slice(0, 1)}</div>
          <div>
            <div style={{ fontSize: 16, fontWeight: 600 }}>{nick}</div>
            <div style={{ fontSize: 12, color: 'var(--h5-color-text-secondary)', marginTop: 4 }}>
              {username}
            </div>
          </div>
        </div>
        <div className="h5-mine-rows">
          <div className="h5-mine-row">
            <span>账号</span>
            <span>{username}</span>
          </div>
          <div className="h5-mine-row">
            <span>角色</span>
            <span>{roleText}</span>
          </div>
          <div className="h5-mine-row">
            <span>部门</span>
            <span>{dept}</span>
          </div>
          <div className="h5-mine-row">
            <span>钉钉 UserId</span>
            <span>{dingtalkUserId}</span>
          </div>
        </div>
      </div>
      <Button danger block style={{ marginTop: 20, minHeight: 44 }} onClick={onLogout}>
        退出登录
      </Button>
    </div>
  )
}
