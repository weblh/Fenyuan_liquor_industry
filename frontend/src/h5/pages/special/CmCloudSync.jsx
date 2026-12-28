import { useState } from 'react'
import { Button, message } from 'antd'
import { cmcloudSyncApi } from '@/api/modules/business'

export default function H5CmCloudSyncPage() {
  const [loading, setLoading] = useState('')

  const run = async (key, fn, okTip) => {
    setLoading(key)
    try {
      const res = await fn()
      message.success(okTip(res) || '同步完成')
    } catch {
      // handled by request
    } finally {
      setLoading('')
    }
  }

  const actions = [
    {
      key: 'master',
      title: '同步经营主数据',
      desc: '客户维护 / 比价 / 新开客户',
      onClick: () =>
        run('master', () => cmcloudSyncApi.syncMaster(), (r) =>
          `客户 ${r?.customers ?? 0} / 比价 ${r?.priceCompare ?? 0}`),
    },
    {
      key: 'bills',
      title: '同步销售单据',
      desc: '销售单 → 库存/排名/在线/结构等',
      onClick: () =>
        run('bills', () => cmcloudSyncApi.syncBills(), (r) =>
          `销售单 ${r?.saleBills ?? 0}`),
    },
    {
      key: 'erp',
      title: '同步 ERP 单据',
      desc: '进销存单据写入本地',
      onClick: () =>
        run('erp', () => cmcloudSyncApi.syncErpBills(), (r) =>
          `ERP单据 ${r?.erpBills ?? 0}`),
    },
    {
      key: 'erpMaster',
      title: '同步 ERP 主数据',
      desc: '客商 / 存货 / 仓库等',
      onClick: () =>
        run('erpMaster', () => cmcloudSyncApi.syncErpMasters('all'), () => '主数据同步完成'),
    },
  ]

  return (
    <div className="h5-page">
      <div className="h5-list-card">
        <h3 className="h5-list-card__title">管家婆同步</h3>
        <p style={{ marginTop: 8, fontSize: 13, color: 'var(--h5-color-text-secondary)', lineHeight: 1.6 }}>
          从 CMCloud 拉取写入本地库；禁止反写管家婆。
        </p>
      </div>
      {actions.map((a) => (
        <div key={a.key} className="h5-list-card">
          <h3 className="h5-list-card__title">{a.title}</h3>
          <p style={{ margin: '6px 0 12px', fontSize: 13, color: 'var(--h5-color-text-secondary)' }}>
            {a.desc}
          </p>
          <Button type="primary" block loading={loading === a.key} disabled={!!loading} onClick={a.onClick}>
            执行同步
          </Button>
        </div>
      ))}
    </div>
  )
}
