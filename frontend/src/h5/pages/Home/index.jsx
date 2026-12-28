import { useMemo, useState } from 'react'
import { Segmented } from 'antd'
import { useNavigate, useSearchParams } from 'react-router-dom'
import { useSelector } from 'react-redux'
import {
  ShoppingOutlined,
  ShopOutlined,
  DatabaseOutlined,
  TransactionOutlined,
  ClusterOutlined,
} from '@ant-design/icons'
import { toH5BizPath } from '@/h5/utils/path'

const SHORTCUTS = [
  { name: '采购工作台', path: '/purchase/workbench', icon: ShoppingOutlined },
  { name: '销售工作台', path: '/sales/workbench', icon: ShopOutlined },
  { name: '库存工作台', path: '/stock/workbench', icon: DatabaseOutlined },
  { name: '往来工作台', path: '/arap/workbench', icon: TransactionOutlined },
  { name: '客商档案', path: '/base/partner', icon: ClusterOutlined },
  { name: '存货档案', path: '/base/product', icon: ClusterOutlined },
]

export default function H5Home() {
  const [searchParams, setSearchParams] = useSearchParams()
  const navigate = useNavigate()
  const title = useSelector((s) => s.app.title)
  const view = searchParams.get('view') === 'screen' ? 'screen' : 'workbench'

  const [seg, setSeg] = useState(view)

  const onSegChange = (v) => {
    setSeg(v)
    if (v === 'screen') setSearchParams({ view: 'screen' })
    else setSearchParams({})
  }

  const shortcuts = useMemo(() => SHORTCUTS, [])

  return (
    <div className="h5-page">
      <div className="h5-home-segment">
        <Segmented
          block
          value={seg}
          onChange={onSegChange}
          options={[
            { label: '工作台', value: 'workbench' },
            { label: '大屏', value: 'screen' },
          ]}
        />
      </div>

      {seg === 'screen' ? (
        <div className="h5-list-card">
          <h3 className="h5-list-card__title">经营大屏</h3>
          <p className="h5-list-card__value" style={{ marginTop: 8, color: 'var(--h5-color-text-secondary)' }}>
            大屏适合横屏/PC 展示。可在钉钉工作台打开 PC 端首页，或后续嵌入精简指标卡。
          </p>
          <div className="h5-list-card__footer">
            <button
              type="button"
              className="h5-header__btn"
              style={{ color: 'var(--h5-color-primary)', fontSize: 14 }}
              onClick={() => window.open(`${import.meta.env.BASE_URL}dashboard`.replace(/\/{2,}/g, '/'), '_blank')}
            >
              打开 PC 大屏
            </button>
          </div>
        </div>
      ) : (
        <>
          <div className="h5-list-card" style={{ marginBottom: 12 }}>
            <h3 className="h5-list-card__title">你好，{title}</h3>
            <p style={{ marginTop: 6, fontSize: 13, color: 'var(--h5-color-text-secondary)' }}>
              移动工作台 · 按权限进入业务与生产模块
            </p>
          </div>
          <h2 className="h5-section-title">常用入口</h2>
          <div className="h5-biz-grid">
            {shortcuts.map((item) => {
              const Icon = item.icon
              return (
                <button
                  key={item.path}
                  type="button"
                  className="h5-biz-grid__item"
                  onClick={() =>
                    navigate(toH5BizPath(item.path), { state: { tabTitle: item.name } })
                  }
                >
                  <span className="h5-biz-grid__icon">
                    <Icon />
                  </span>
                  <span className="h5-biz-grid__name">{item.name}</span>
                </button>
              )
            })}
          </div>
        </>
      )}
    </div>
  )
}
