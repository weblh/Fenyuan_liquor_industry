import { useEffect, useState } from 'react'
import { Alert, Button, Form, Input, Popconfirm, Space, Table, message } from 'antd'
import { ReloadOutlined, SearchOutlined, SyncOutlined } from '@ant-design/icons'
import Permission from '@/components/Permission'
import { stockApi } from '@/api/modules/erp'

export default function ErpStockBalancePage() {
  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [total, setTotal] = useState(0)
  const [query, setQuery] = useState({ current: 1, size: 20 })
  const [form] = Form.useForm()

  const fetchList = async (params = query) => {
    setLoading(true)
    try {
      const res = await stockApi.balances(params)
      setData(res?.records || [])
      setTotal(res?.total || 0)
      setQuery(params)
    } catch {
      setData([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList({ current: 1, size: 20 })
  }, [])

  const onRebuild = async () => {
    const n = await stockApi.rebuild()
    message.success(`已按 ${n} 张过账进销存单据重算库存`)
    fetchList({ ...query, current: 1 })
  }

  return (
    <div>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="ERP 库存余额（过账汇总）"
        description="对齐管家婆：采购单/估价入库/销售退货等入库，销售单/采购退货等出库；同步或本地过账都会驱动库存。看板「汾源酒库存」仍为快照通道。"
      />
      <Form
        form={form}
        layout="inline"
        style={{ marginBottom: 12 }}
        onFinish={(v) => fetchList({ ...query, current: 1, ...v })}
      >
        <Form.Item name="productName"><Input allowClear placeholder="存货" /></Form.Item>
        <Form.Item name="warehouseName"><Input allowClear placeholder="仓库" /></Form.Item>
        <Form.Item>
          <Space>
            <Button type="primary" htmlType="submit" icon={<SearchOutlined />}>查询</Button>
            <Button icon={<ReloadOutlined />} onClick={() => { form.resetFields(); fetchList({ current: 1, size: 20 }) }}>重置</Button>
            <Permission code="erp:bill:edit">
              <Popconfirm title="按全部已过账进销存单据重算库存？" onConfirm={onRebuild}>
                <Button icon={<SyncOutlined />}>重算库存</Button>
              </Popconfirm>
            </Permission>
          </Space>
        </Form.Item>
      </Form>
      <Table
        rowKey="id"
        loading={loading}
        dataSource={data}
        columns={[
          { title: '存货', dataIndex: 'productName' },
          { title: '存货ID', dataIndex: 'productId', width: 90 },
          { title: '仓库', dataIndex: 'warehouseName', width: 120 },
          { title: '数量', dataIndex: 'qty', width: 110 },
          { title: '金额', dataIndex: 'amount', width: 110 },
          { title: '更新时间', dataIndex: 'updateTime', width: 180 },
        ]}
        pagination={{
          current: query.current,
          pageSize: query.size,
          total,
          onChange: (current, size) => fetchList({ ...query, current, size }),
        }}
      />
    </div>
  )
}
