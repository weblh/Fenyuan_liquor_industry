import { useEffect, useState } from 'react'
import { Modal, Spin, message } from 'antd'
import { stockApi } from '@/api/modules/erp'
import H5ListToolbar from '@/h5/components/H5ListToolbar'
import H5ListCard from '@/h5/components/H5ListCard'
import { buildH5BizMoreItems } from '@/h5/utils/moreItems'
import usePermission from '@/hooks/usePermission'

export default function H5StockBalancePage() {
  const { hasPerm } = usePermission()
  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [keyword, setKeyword] = useState('')

  const fetchList = async () => {
    setLoading(true)
    try {
      const res = await stockApi.balances({
        current: 1,
        size: 50,
        productName: keyword || undefined,
      })
      setData(res?.records || [])
    } catch {
      setData([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  const moreItems = buildH5BizMoreItems([
    { key: 'reload', label: '刷新', onClick: fetchList },
    hasPerm('erp:bill:edit')
      ? {
          key: 'rebuild',
          label: '重算库存',
          onClick: () => {
            Modal.confirm({
              title: '按已过账单据重算库存？',
              onOk: async () => {
                const n = await stockApi.rebuild()
                message.success(`已按 ${n} 张单据重算`)
                fetchList()
              },
            })
          },
        }
      : null,
  ])

  return (
    <div className="h5-page">
      <H5ListToolbar
        keyword={keyword}
        onKeywordChange={setKeyword}
        onSearch={fetchList}
        placeholder="搜索存货"
        moreItems={moreItems}
      />
      <Spin spinning={loading}>
        {!data.length && !loading ? (
          <div className="h5-empty-tip">暂无库存余额</div>
        ) : (
          data.map((row) => (
            <H5ListCard
              key={row.id}
              title={row.productName || `存货#${row.productId}`}
              fields={[
                { label: '仓库', value: row.warehouseName },
                { label: '数量', value: row.qty },
                { label: '金额', value: row.amount },
                { label: '更新', value: row.updateTime },
              ]}
            />
          ))
        )}
      </Spin>
    </div>
  )
}
