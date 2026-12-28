import { useEffect, useState } from 'react'
import { Spin, message } from 'antd'
import { searchBankVouchers } from '@/api/modules/bankVoucher'
import H5ListToolbar from '@/h5/components/H5ListToolbar'
import H5ListCard from '@/h5/components/H5ListCard'
import { buildH5BizMoreItems } from '@/h5/utils/moreItems'

export default function H5BankVoucherPage() {
  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [keyword, setKeyword] = useState('')

  const fetchList = async () => {
    setLoading(true)
    try {
      const res = await searchBankVouchers({
        current: 1,
        size: 50,
        keyword: keyword || undefined,
      })
      setData(res?.records || res?.list || (Array.isArray(res) ? res : []))
    } catch {
      setData([])
      message.error('加载银行流水失败')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  return (
    <div className="h5-page">
      <H5ListToolbar
        keyword={keyword}
        onKeywordChange={setKeyword}
        onSearch={fetchList}
        placeholder="搜索流水"
        moreItems={buildH5BizMoreItems([{ key: 'reload', label: '刷新', onClick: fetchList }])}
      />
      <Spin spinning={loading}>
        {!data.length && !loading ? (
          <div className="h5-empty-tip">暂无银行流水</div>
        ) : (
          data.map((row, idx) => (
            <H5ListCard
              key={row.id || idx}
              title={row.oppositeAccountName || row.summary || `流水${idx + 1}`}
              fields={[
                { label: '金额', value: row.amount ?? row.creditAmount ?? row.debitAmount },
                { label: '日期', value: row.tradeDate || row.bizDate },
                { label: '账号', value: row.bankAccount || row.accountNo },
                { label: '渠道', value: row.channelKey || row.channel },
              ]}
            />
          ))
        )}
      </Spin>
    </div>
  )
}
