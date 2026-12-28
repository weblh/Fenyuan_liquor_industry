import { useEffect, useState } from 'react'
import { Spin } from 'antd'
import { reconcileApi } from '@/api/modules/erp'
import H5ListCard from '@/h5/components/H5ListCard'

export default function H5ReconcilePage() {
  const [loading, setLoading] = useState(true)
  const [overview, setOverview] = useState(null)
  const [bills, setBills] = useState([])

  useEffect(() => {
    let cancelled = false
    ;(async () => {
      setLoading(true)
      try {
        const [ov, list] = await Promise.all([
          reconcileApi.overview(),
          reconcileApi.bills({ current: 1, size: 30 }),
        ])
        if (!cancelled) {
          setOverview(ov)
          setBills(list?.records || list?.list || (Array.isArray(list) ? list : []))
        }
      } catch {
        if (!cancelled) {
          setOverview(null)
          setBills([])
        }
      } finally {
        if (!cancelled) setLoading(false)
      }
    })()
    return () => {
      cancelled = true
    }
  }, [])

  return (
    <div className="h5-page">
      <Spin spinning={loading}>
        <div className="h5-list-card">
          <h3 className="h5-list-card__title">同步对账概览</h3>
          <div className="h5-list-card__grid" style={{ marginTop: 10 }}>
            {overview && typeof overview === 'object'
              ? Object.entries(overview)
                  .slice(0, 8)
                  .map(([k, v]) => (
                    <div key={k} className="h5-list-card__field">
                      <span className="h5-list-card__label">{k}</span>
                      <div className="h5-list-card__value">
                        {typeof v === 'object' ? JSON.stringify(v) : String(v ?? '—')}
                      </div>
                    </div>
                  ))
              : (
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">状态</span>
                  <div className="h5-list-card__value">暂无概览数据</div>
                </div>
              )}
          </div>
        </div>
        <h2 className="h5-section-title">对账单据</h2>
        {!bills.length ? (
          <div className="h5-empty-tip">暂无对账明细</div>
        ) : (
          bills.map((row, idx) => (
            <H5ListCard
              key={row.id || idx}
              title={row.billNo || row.sourceBillNo || `记录${idx + 1}`}
              fields={[
                { label: '类型', value: row.billType || row.type },
                { label: '日期', value: row.billDate || row.date },
                { label: '金额', value: row.amount || row.totalAmount },
                { label: '状态', value: row.status || row.diffStatus },
              ]}
            />
          ))
        )}
      </Spin>
    </div>
  )
}
