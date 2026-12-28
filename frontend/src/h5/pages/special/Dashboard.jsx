import { useEffect, useState } from 'react'
import { Spin } from 'antd'
import { getDashboardOverview } from '@/api'

export default function H5DashboardPage() {
  const [loading, setLoading] = useState(true)
  const [data, setData] = useState(null)

  useEffect(() => {
    getDashboardOverview()
      .then(setData)
      .catch(() => setData(null))
      .finally(() => setLoading(false))
  }, [])

  const summary = data?.summary || {}
  const cards = [
    { label: '销售额', value: summary.saleAmount ?? summary.salesAmount },
    { label: '回款', value: summary.paymentAmount ?? summary.receiptAmount },
    { label: '库存金额', value: summary.inventoryAmount },
    { label: '应收', value: summary.receivableAmount },
  ]

  return (
    <div className="h5-page">
      <Spin spinning={loading}>
        <div className="h5-biz-grid">
          {cards.map((c) => (
            <div key={c.label} className="h5-list-card" style={{ marginBottom: 0 }}>
              <span className="h5-list-card__label">{c.label}</span>
              <div className="h5-list-card__title" style={{ marginTop: 6 }}>
                {c.value != null ? Number(c.value).toLocaleString('zh-CN') : '—'}
              </div>
            </div>
          ))}
        </div>
        <div className="h5-list-card" style={{ marginTop: 12 }}>
          <h3 className="h5-list-card__title">经营概览</h3>
          <p style={{ marginTop: 8, fontSize: 13, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
            完整大屏图表请用 PC 端「首页 / 子大屏」。此处为移动端指标摘要。
          </p>
        </div>
      </Spin>
    </div>
  )
}
