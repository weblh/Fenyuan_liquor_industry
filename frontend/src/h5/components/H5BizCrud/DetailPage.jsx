import { useEffect, useState } from 'react'
import { Button, Spin, Descriptions } from 'antd'
import { useLocation, useNavigate, useParams } from 'react-router-dom'
import H5FormPage from '@/h5/components/H5FormPage'
import { h5OpenForm } from '@/h5/utils/nav'

export default function H5BizDetailPage({ title, api, fields, rowKey = 'id', listPath }) {
  const { id } = useParams()
  const navigate = useNavigate()
  const location = useLocation()
  const [loading, setLoading] = useState(true)
  const [row, setRow] = useState(null)

  useEffect(() => {
    let cancelled = false
    ;(async () => {
      setLoading(true)
      try {
        let detail = null
        if (api.detail) detail = await api.detail(id)
        else if (api.get) detail = await api.get(id)
        if (!detail) {
          const res = await api.list({ current: 1, size: 200 })
          const list = res?.records || res?.list || []
          detail = list.find((r) => String(r[rowKey]) === String(id))
        }
        if (!cancelled) setRow(detail || null)
      } finally {
        if (!cancelled) setLoading(false)
      }
    })()
    return () => {
      cancelled = true
    }
  }, [id])

  const base = listPath || location.pathname.replace(/\/detail\/.+$/, '')

  return (
    <H5FormPage
      showFooter
      footer={
        <div className="h5-form-page__footer">
          <Button onClick={() => navigate(-1)}>返回</Button>
          <Button
            type="primary"
            onClick={() => h5OpenForm(navigate, base, { id, title: `编辑${title || ''}` })}
          >
            编辑
          </Button>
        </div>
      }
    >
      <Spin spinning={loading}>
        {row ? (
          <div className="h5-list-card">
            <Descriptions column={1} size="small">
              {fields
                .filter((f) => f.detail !== false)
                .map((f) => (
                  <Descriptions.Item key={f.name} label={f.label}>
                    {f.options?.find((o) => o.value === row[f.name])?.label ??
                      row[f.name] ??
                      '—'}
                  </Descriptions.Item>
                ))}
            </Descriptions>
          </div>
        ) : (
          !loading && <div className="h5-empty-tip">未找到数据</div>
        )}
      </Spin>
    </H5FormPage>
  )
}
