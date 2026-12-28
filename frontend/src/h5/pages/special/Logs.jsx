import { useEffect, useState } from 'react'
import { Spin } from 'antd'
import { useLocation } from 'react-router-dom'
import { getLoginLogList, getOperLogList } from '@/api/modules/log'
import H5ListToolbar from '@/h5/components/H5ListToolbar'
import H5ListCard from '@/h5/components/H5ListCard'
import { buildH5BizMoreItems } from '@/h5/utils/moreItems'

export default function H5LogsPage() {
  const location = useLocation()
  const isLogin = location.pathname.includes('/log/login')
  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [keyword, setKeyword] = useState('')

  const fetchList = async () => {
    setLoading(true)
    try {
      const api = isLogin ? getLoginLogList : getOperLogList
      const res = await api({
        current: 1,
        size: 50,
        username: keyword || undefined,
        title: keyword || undefined,
      })
      setData(res?.records || res?.list || [])
    } catch {
      setData([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [isLogin])

  return (
    <div className="h5-page">
      <H5ListToolbar
        keyword={keyword}
        onKeywordChange={setKeyword}
        onSearch={fetchList}
        placeholder={isLogin ? '搜索用户名' : '搜索操作标题'}
        moreItems={buildH5BizMoreItems([{ key: 'reload', label: '刷新', onClick: fetchList }])}
      />
      <Spin spinning={loading}>
        {!data.length && !loading ? (
          <div className="h5-empty-tip">暂无日志</div>
        ) : (
          data.map((row) => (
            <H5ListCard
              key={row.id}
              title={isLogin ? row.username || row.userName : row.title || row.operModule}
              fields={
                isLogin
                  ? [
                      { label: 'IP', value: row.ipaddr || row.loginIp },
                      { label: '地点', value: row.loginLocation },
                      { label: '时间', value: row.loginTime || row.createTime },
                      { label: '结果', value: row.status === 0 || row.status === '0' ? '失败' : '成功' },
                    ]
                  : [
                      { label: '操作人', value: row.operName || row.username },
                      { label: '方法', value: row.method || row.requestMethod },
                      { label: '时间', value: row.operTime || row.createTime },
                      { label: '状态', value: row.status === 0 || row.status === '0' ? '异常' : '正常' },
                    ]
              }
            />
          ))
        )}
      </Spin>
    </div>
  )
}
