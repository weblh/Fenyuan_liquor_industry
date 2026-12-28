import { useEffect, useState } from 'react'
import {
  Alert, Card, Col, Row, Statistic, Table, Tag, Button, Space, Select, Form,
} from 'antd'
import { ReloadOutlined, CloudSyncOutlined, DownloadOutlined } from '@ant-design/icons'
import { useNavigate } from 'react-router-dom'
import { BILL_LABELS, reconcileApi } from '@/api/modules/erp'

const BILL_TYPE_OPTIONS = Object.entries(BILL_LABELS).map(([value, label]) => ({ value, label }))

function downloadBlob(blob, filename) {
  const url = window.URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = filename
  a.click()
  window.URL.revokeObjectURL(url)
}

export default function ErpReconcilePage() {
  const navigate = useNavigate()
  const [loading, setLoading] = useState(false)
  const [detailLoading, setDetailLoading] = useState(false)
  const [data, setData] = useState(null)
  const [details, setDetails] = useState([])
  const [filterForm] = Form.useForm()

  const load = async () => {
    setLoading(true)
    try {
      const res = await reconcileApi.overview()
      setData(res)
    } catch {
      setData(null)
    } finally {
      setLoading(false)
    }
  }

  const loadDetails = async (values) => {
    setDetailLoading(true)
    try {
      const v = values || filterForm.getFieldsValue()
      const params = {
        billType: v.billType || undefined,
        syncedOnly: v.source === 'synced' ? true : undefined,
        localOnly: v.source === 'local' ? true : undefined,
        limit: 500,
      }
      const res = await reconcileApi.bills(params)
      setDetails(Array.isArray(res) ? res : [])
    } catch {
      setDetails([])
    } finally {
      setDetailLoading(false)
    }
  }

  const onExport = async () => {
    const v = filterForm.getFieldsValue()
    const blob = await reconcileApi.exportBills({
      billType: v.billType || undefined,
      syncedOnly: v.source === 'synced' ? true : undefined,
      localOnly: v.source === 'local' ? true : undefined,
    })
    downloadBlob(blob, 'erp-reconcile-bills.csv')
  }

  useEffect(() => {
    load()
    loadDetails({})
  }, [])

  const billColumns = [
    { title: '单据', dataIndex: 'typeLabel', width: 140 },
    { title: '编码', dataIndex: 'typeCode', width: 140 },
    { title: '合计', dataIndex: 'totalCnt', width: 80 },
    {
      title: '同步',
      dataIndex: 'syncedCnt',
      width: 80,
      render: (v) => <Tag color="blue">{v}</Tag>,
    },
    {
      title: '本地',
      dataIndex: 'localCnt',
      width: 80,
      render: (v) => <Tag>{v}</Tag>,
    },
    {
      title: '通道',
      dataIndex: 'syncChannel',
      width: 120,
      render: (v) => (v?.includes('本地') ? <Tag color="orange">{v}</Tag> : <Tag color="green">{v}</Tag>),
    },
    { title: '最近更新', dataIndex: 'lastUpdate', width: 170 },
    { title: '说明', dataIndex: 'note', ellipsis: true },
  ]

  const arapColumns = [
    { title: '往来', dataIndex: 'typeLabel', width: 160 },
    { title: '编码', dataIndex: 'typeCode', width: 140 },
    { title: '合计', dataIndex: 'totalCnt', width: 80 },
    { title: '同步', dataIndex: 'syncedCnt', width: 80, render: (v) => <Tag color="blue">{v}</Tag> },
    { title: '本地', dataIndex: 'localCnt', width: 80 },
    { title: '最近更新', dataIndex: 'lastUpdate', width: 170 },
  ]

  const detailColumns = [
    { title: '单据', dataIndex: 'billTypeLabel', width: 120 },
    { title: '本系统单号', dataIndex: 'billNo', width: 160 },
    { title: '源单号', dataIndex: 'sourceBillNo', width: 140 },
    { title: '日期', dataIndex: 'billDate', width: 110 },
    { title: '往来单位', dataIndex: 'partnerName', ellipsis: true },
    { title: '数量', dataIndex: 'totalQty', width: 90 },
    { title: '金额', dataIndex: 'totalAmount', width: 100 },
    {
      title: '状态',
      dataIndex: 'statusLabel',
      width: 80,
      render: (v, row) => v || row.status,
    },
    {
      title: '来源',
      dataIndex: 'source',
      width: 110,
      render: (v, row) => <Tag color={row.synced ? 'blue' : 'default'}>{v}</Tag>,
    },
  ]

  return (
    <div>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message={`ERP 同步对账（${data?.accountSetName || '广东汾源酒业有限公司'}）`}
        description={(data?.notes || []).join(' ')}
      />
      <Space style={{ marginBottom: 16 }} wrap>
        <Button icon={<ReloadOutlined />} loading={loading} onClick={() => { load(); loadDetails() }}>
          刷新
        </Button>
        <Button type="primary" icon={<CloudSyncOutlined />} onClick={() => navigate('/business/cmcloud-sync')}>
          去管家婆同步
        </Button>
        <Button icon={<DownloadOutlined />} onClick={onExport}>
          导出明细 CSV
        </Button>
      </Space>
      <Row gutter={16} style={{ marginBottom: 16 }}>
        <Col xs={12} md={4}><Card><Statistic title="单据合计" value={data?.billTotal ?? 0} /></Card></Col>
        <Col xs={12} md={4}><Card><Statistic title="单据已同步" value={data?.billSynced ?? 0} /></Card></Col>
        <Col xs={12} md={4}><Card><Statistic title="单据本地" value={data?.billLocal ?? 0} /></Card></Col>
        <Col xs={12} md={4}><Card><Statistic title="往来合计" value={data?.arapTotal ?? 0} /></Card></Col>
        <Col xs={12} md={4}><Card><Statistic title="客商" value={data?.partnerTotal ?? 0} /></Card></Col>
        <Col xs={12} md={4}><Card><Statistic title="存货/仓库" value={`${data?.productTotal ?? 0}/${data?.warehouseTotal ?? 0}`} /></Card></Col>
      </Row>
      <Card title="业务单据对账（汇总）" style={{ marginBottom: 16 }}>
        <Table
          rowKey="typeCode"
          loading={loading}
          columns={billColumns}
          dataSource={data?.billRows || []}
          pagination={false}
          size="small"
          scroll={{ x: 1000 }}
        />
      </Card>
      <Card title="往来对账" style={{ marginBottom: 16 }}>
        <Table
          rowKey="typeCode"
          loading={loading}
          columns={arapColumns}
          dataSource={data?.arapRows || []}
          pagination={false}
          size="small"
        />
      </Card>
      <Card title="单据明细对账">
        <Form
          form={filterForm}
          layout="inline"
          style={{ marginBottom: 12 }}
          onFinish={loadDetails}
          initialValues={{ source: undefined }}
        >
          <Form.Item name="billType" label="单据类型">
            <Select
              allowClear
              placeholder="全部"
              style={{ width: 180 }}
              options={BILL_TYPE_OPTIONS}
            />
          </Form.Item>
          <Form.Item name="source" label="来源">
            <Select
              allowClear
              placeholder="全部"
              style={{ width: 140 }}
              options={[
                { label: '管家婆同步', value: 'synced' },
                { label: '本地录入', value: 'local' },
              ]}
            />
          </Form.Item>
          <Form.Item>
            <Button type="primary" htmlType="submit" loading={detailLoading}>查询明细</Button>
          </Form.Item>
        </Form>
        <Table
          rowKey="id"
          loading={detailLoading}
          columns={detailColumns}
          dataSource={details}
          size="small"
          scroll={{ x: 1100 }}
          pagination={{ pageSize: 20 }}
        />
      </Card>
    </div>
  )
}
