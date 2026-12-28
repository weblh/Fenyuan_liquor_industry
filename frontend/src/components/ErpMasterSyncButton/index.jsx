import { useState } from 'react'
import { Button, Tooltip, message } from 'antd'
import { CloudSyncOutlined } from '@ant-design/icons'
import Permission from '@/components/Permission'
import { cmcloudSyncApi } from '@/api/modules/business'

/**
 * 列表页「同步管家婆」：只读拉取主档/字典到本地。
 * type: partner | product | warehouse | unit | remark | all
 */
export default function ErpMasterSyncButton({ type = 'all', onDone, label }) {
  const [loading, setLoading] = useState(false)

  const onSync = async () => {
    setLoading(true)
    try {
      const res = await cmcloudSyncApi.syncErpMasters(type)
      const detailText = res?.details
        ? Object.entries(res.details).map(([k, v]) => `${k}:${v}`).join('，')
        : ''
      message.success(res?.message || `同步完成${detailText ? `（${detailText}）` : ''}`)
      if (res?.warnings && Object.keys(res.warnings).length) {
        const tips = Object.entries(res.warnings).map(([k, v]) => `${k}: ${v}`).join('；')
        message.warning(tips, 6)
      }
      onDone?.(res)
    } catch {
      // request interceptor
    } finally {
      setLoading(false)
    }
  }

  return (
    <Permission permission="business:cmcloud:sync">
      <Tooltip title="从管家婆财贸 API 只读同步到本库（禁止反写）">
        <Button icon={<CloudSyncOutlined />} loading={loading} onClick={onSync}>
          {label || '同步管家婆'}
        </Button>
      </Tooltip>
    </Permission>
  )
}
