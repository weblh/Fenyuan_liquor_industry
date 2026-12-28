import { useNavigate } from 'react-router-dom'
import { toH5BizPath } from '@/h5/utils/path'

const FLOW = [
  { name: '请购单', path: '/purchase/req' },
  { name: '采购订单', path: '/purchase/order' },
  { name: '采购单', path: '/purchase/bill' },
  { name: '销售订单', path: '/sales/order' },
  { name: '销售单', path: '/sales/bill' },
  { name: '应收/应付', path: '/arap/receivable' },
]

export default function H5RelationsPage() {
  const navigate = useNavigate()
  return (
    <div className="h5-page">
      <div className="h5-list-card">
        <h3 className="h5-list-card__title">表关联流程</h3>
        <p style={{ marginTop: 8, fontSize: 13, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
          进销存单据可下推关联；详情页可查看上下游。以下为常用跳转。
        </p>
      </div>
      {FLOW.map((item, idx) => (
        <button
          key={item.path}
          type="button"
          className="h5-list-card"
          style={{ width: '100%', textAlign: 'left', cursor: 'pointer' }}
          onClick={() => navigate(toH5BizPath(item.path), { state: { tabTitle: item.name } })}
        >
          <div className="h5-list-card__head">
            <h3 className="h5-list-card__title">
              {idx + 1}. {item.name}
            </h3>
          </div>
        </button>
      ))}
    </div>
  )
}
