import { useEffect, useState } from 'react'
import { Alert, Card, Descriptions, Spin, Tag } from 'antd'
import { accountContextApi } from '@/api/modules/erp'

export default function AccountContextPage() {
  const [loading, setLoading] = useState(true)
  const [data, setData] = useState(null)

  useEffect(() => {
    accountContextApi.get()
      .then((res) => setData(res))
      .finally(() => setLoading(false))
  }, [])

  return (
    <div>
      <Alert
        type="warning"
        showIcon
        style={{ marginBottom: 16 }}
        message="账套上下文"
        description="仅保存公司/账套/操作员编号；口令只存在于本机管家婆客户端，禁止写入本系统。"
      />
      <Card>
        <Spin spinning={loading}>
          <Descriptions column={1} bordered size="small">
            <Descriptions.Item label="云主体">{data?.cloudOrgName || '-'}</Descriptions.Item>
            <Descriptions.Item label="账套">{data?.accountSetName || '-'}</Descriptions.Item>
            <Descriptions.Item label="操作员编号">{data?.operatorCode || '-'}</Descriptions.Item>
            <Descriptions.Item label="同步模式">{data?.syncMode || '-'}</Descriptions.Item>
            <Descriptions.Item label="API 模式">{data?.apiMode || '-'}</Descriptions.Item>
            <Descriptions.Item label="API 地址">{data?.apiBaseUrl || '-'}</Descriptions.Item>
            <Descriptions.Item label="同步开关">
              {data?.syncEnabled ? <Tag color="green">开启</Tag> : <Tag>关闭</Tag>}
            </Descriptions.Item>
            <Descriptions.Item label="反写管家婆">
              {data?.writeBackEnabled ? <Tag color="red">允许</Tag> : <Tag color="green">禁止</Tag>}
            </Descriptions.Item>
          </Descriptions>
        </Spin>
      </Card>
    </div>
  )
}
