import { Button } from 'antd'
import { useLocation, useNavigate } from 'react-router-dom'
import { toPcBizPath } from '@/h5/utils/path'

/** 尚未迁移到 H5 卡片页的业务：引导回宫格或说明 */
export default function H5BizPlaceholder({ title }) {
  const location = useLocation()
  const navigate = useNavigate()
  const pcPath = toPcBizPath(location.pathname.replace(/\/(form|detail)(\/.*)?$/, ''))

  return (
    <div className="h5-page">
      <div className="h5-list-card">
        <h3 className="h5-list-card__title">{title || '功能迁移中'}</h3>
        <p style={{ marginTop: 8, fontSize: 14, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
          该菜单的 H5 卡片列表尚未接入。可返回业务/生产宫格，或在 PC 端打开：
          <code style={{ marginLeft: 4 }}>{pcPath}</code>
        </p>
        <div className="h5-list-card__footer">
          <Button onClick={() => navigate('/h5/biz')}>返回业务</Button>
          <Button type="primary" onClick={() => navigate('/h5/home')}>
            回首页
          </Button>
        </div>
      </div>
    </div>
  )
}
