import { useLocation, useNavigate } from 'react-router-dom'
import { toH5BizPath } from '@/h5/utils/path'

const LINKS = [
  { name: '凭证记录', path: '/finance/kingdee-voucher', hint: '已写金蝶凭证' },
  { name: '金蝶账套', path: '/kingdee/account-set', hint: '账套配置' },
  { name: '账号密码', path: '/kingdee/credential', hint: '金蝶登录凭据' },
  { name: '银行流水凭证', path: '/kingdee/bank-voucher', hint: '出纳衔接' },
]

export default function H5LedgerPage() {
  const location = useLocation()
  const navigate = useNavigate()
  const isCashier = location.pathname.includes('/cashier/')
  const title = isCashier ? '出纳衔接（金蝶）' : '总账衔接（金蝶）'

  return (
    <div className="h5-page">
      <div className="h5-list-card">
        <h3 className="h5-list-card__title">{title}</h3>
        <p style={{ marginTop: 8, fontSize: 13, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
          不克隆管家婆总账/出纳 UI。凭证与银行流水在金蝶侧处理；本系统保留衔接入口。
        </p>
      </div>
      {LINKS.map((item) => (
        <button
          key={item.path}
          type="button"
          className="h5-list-card"
          style={{ width: '100%', textAlign: 'left', cursor: 'pointer' }}
          onClick={() => navigate(toH5BizPath(item.path), { state: { tabTitle: item.name } })}
        >
          <div className="h5-list-card__head">
            <h3 className="h5-list-card__title">{item.name}</h3>
          </div>
          <div className="h5-list-card__value" style={{ color: 'var(--h5-color-text-secondary)' }}>
            {item.hint}
          </div>
        </button>
      ))}
    </div>
  )
}
