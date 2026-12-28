import { useEffect, useState } from 'react'
import { Spin, Tag } from 'antd'
import { accountContextApi } from '@/api/modules/erp'

export default function H5AccountContextPage() {
  const [loading, setLoading] = useState(true)
  const [data, setData] = useState(null)

  useEffect(() => {
    accountContextApi
      .get()
      .then(setData)
      .finally(() => setLoading(false))
  }, [])

  const rows = [
    { label: '云主体', value: data?.cloudOrgName },
    { label: '账套', value: data?.accountSetName },
    { label: '操作员编号', value: data?.operatorCode },
    { label: '同步模式', value: data?.syncMode },
    { label: 'API 模式', value: data?.apiMode },
    { label: 'API 地址', value: data?.apiBaseUrl },
  ]

  return (
    <div className="h5-page">
      <div className="h5-list-card" style={{ marginBottom: 12 }}>
        <p style={{ margin: 0, fontSize: 13, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
          仅保存公司/账套/操作员编号；口令只存在于本机管家婆客户端，禁止写入本系统。
        </p>
      </div>
      <Spin spinning={loading}>
        <div className="h5-mine-card">
          <div className="h5-mine-rows">
            {rows.map((r) => (
              <div key={r.label} className="h5-mine-row">
                <span>{r.label}</span>
                <span>{r.value || '—'}</span>
              </div>
            ))}
            <div className="h5-mine-row">
              <span>同步开关</span>
              <span>{data?.syncEnabled ? <Tag color="green">开启</Tag> : <Tag>关闭</Tag>}</span>
            </div>
            <div className="h5-mine-row">
              <span>反写管家婆</span>
              <span>
                {data?.writeBackEnabled ? <Tag color="red">允许</Tag> : <Tag color="green">禁止</Tag>}
              </span>
            </div>
          </div>
        </div>
      </Spin>
    </div>
  )
}
