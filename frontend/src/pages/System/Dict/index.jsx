import { useEffect, useState } from 'react'
import {
  Button, Col, Form, Input, InputNumber, Modal, Popconfirm, Row, Select, Space, Table, Tag, message,
} from 'antd'
import { PlusOutlined, ReloadOutlined, SearchOutlined } from '@ant-design/icons'
import Permission from '@/components/Permission'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { dictDataApi, dictTypeApi } from '@/api/modules/dict'

const STATUS_OPTS = [
  { label: '启用', value: 1 },
  { label: '禁用', value: 0 },
]

export default function DictPage() {
  const [typeLoading, setTypeLoading] = useState(false)
  const [dataLoading, setDataLoading] = useState(false)
  const [types, setTypes] = useState([])
  const [typeTotal, setTypeTotal] = useState(0)
  const [typeQuery, setTypeQuery] = useState({ current: 1, size: 10 })
  const [selectedTypeId, setSelectedTypeId] = useState(null)
  const [dataRows, setDataRows] = useState([])
  const [dataTotal, setDataTotal] = useState(0)
  const [dataQuery, setDataQuery] = useState({ current: 1, size: 10 })
  const [typeSearch] = Form.useForm()
  const [dataSearch] = Form.useForm()
  const [typeForm] = Form.useForm()
  const [dataForm] = Form.useForm()
  const [typeOpen, setTypeOpen] = useState(false)
  const [dataOpen, setDataOpen] = useState(false)
  const [editingType, setEditingType] = useState(null)
  const [editingData, setEditingData] = useState(null)

  const fetchTypes = async (params = typeQuery) => {
    setTypeLoading(true)
    try {
      const values = typeSearch.getFieldsValue()
      const res = await dictTypeApi.list({ ...params, ...values })
      const list = res?.records || []
      setTypes(list)
      setTypeTotal(res?.total || 0)
      setTypeQuery(params)
      if (!selectedTypeId && list.length) {
        setSelectedTypeId(list[0].id)
      }
    } catch {
      setTypes([])
    } finally {
      setTypeLoading(false)
    }
  }

  const fetchData = async (params = dataQuery, typeId = selectedTypeId) => {
    if (!typeId) {
      setDataRows([])
      setDataTotal(0)
      return
    }
    setDataLoading(true)
    try {
      const values = dataSearch.getFieldsValue()
      const res = await dictDataApi.list({ ...params, dictTypeId: typeId, ...values })
      setDataRows(res?.records || [])
      setDataTotal(res?.total || 0)
      setDataQuery(params)
    } catch {
      setDataRows([])
    } finally {
      setDataLoading(false)
    }
  }

  useEffect(() => {
    fetchTypes()
  }, [])

  useEffect(() => {
    fetchData({ current: 1, size: dataQuery.size }, selectedTypeId)
  }, [selectedTypeId])

  const openTypeModal = (record) => {
    setEditingType(record || null)
    typeForm.resetFields()
    typeForm.setFieldsValue(record || { status: 1 })
    setTypeOpen(true)
  }

  const submitType = async () => {
    const values = await typeForm.validateFields()
    if (editingType) {
      await dictTypeApi.update(editingType.id, values)
      message.success('类型已更新')
    } else {
      await dictTypeApi.create(values)
      message.success('类型已新增')
    }
    setTypeOpen(false)
    fetchTypes()
  }

  const openDataModal = (record) => {
    if (!selectedTypeId) {
      message.warning('请先选择字典类型')
      return
    }
    setEditingData(record || null)
    dataForm.resetFields()
    dataForm.setFieldsValue(record || { status: 1, sort: 0, isDefault: 0, dictTypeId: selectedTypeId })
    setDataOpen(true)
  }

  const submitData = async () => {
    const values = await dataForm.validateFields()
    const payload = { ...values, dictTypeId: selectedTypeId }
    if (editingData) {
      await dictDataApi.update(editingData.id, payload)
      message.success('字典项已更新')
    } else {
      await dictDataApi.create(payload)
      message.success('字典项已新增')
    }
    setDataOpen(false)
    fetchData()
  }

  const typeColumns = [
    { title: '名称', dataIndex: 'name', ellipsis: true },
    { title: '编码', dataIndex: 'code', width: 140 },
    {
      title: '状态',
      dataIndex: 'status',
      width: 70,
      render: (v) => (v === 1 ? <Tag color="green">启用</Tag> : <Tag>禁用</Tag>),
    },
    {
      title: '操作',
      width: 120,
      render: (_, row) => (
        <Space size={0}>
          <Permission permission="system:dict:edit">
            <Button type="link" size="small" onClick={(e) => { e.stopPropagation(); openTypeModal(row) }}>编辑</Button>
          </Permission>
          <Permission permission="system:dict:delete">
            <Popconfirm title="删除类型将同时删除其字典项？" onConfirm={() => dictTypeApi.remove(row.id).then(() => {
              message.success('已删除')
              if (selectedTypeId === row.id) setSelectedTypeId(null)
              fetchTypes()
            })}>
              <Button type="link" size="small" danger onClick={(e) => e.stopPropagation()}>删除</Button>
            </Popconfirm>
          </Permission>
        </Space>
      ),
    },
  ]

  const dataColumns = [
    { title: '标签', dataIndex: 'label' },
    { title: '值', dataIndex: 'value', width: 120 },
    { title: '排序', dataIndex: 'sort', width: 70 },
    {
      title: '默认',
      dataIndex: 'isDefault',
      width: 70,
      render: (v) => (v === 1 ? '是' : '否'),
    },
    {
      title: '状态',
      dataIndex: 'status',
      width: 70,
      render: (v) => (v === 1 ? <Tag color="green">启用</Tag> : <Tag>禁用</Tag>),
    },
    {
      title: '操作',
      width: 120,
      render: (_, row) => (
        <Space size={0}>
          <Permission permission="system:dict:edit">
            <Button type="link" size="small" onClick={() => openDataModal(row)}>编辑</Button>
          </Permission>
          <Permission permission="system:dict:delete">
            <Popconfirm title="确认删除？" onConfirm={() => dictDataApi.remove(row.id).then(() => {
              message.success('已删除')
              fetchData()
            })}>
              <Button type="link" size="small" danger>删除</Button>
            </Popconfirm>
          </Permission>
        </Space>
      ),
    },
  ]

  return (
    <div>
      <Row gutter={16}>
        <Col span={10}>
          <Form form={typeSearch} layout="inline" style={{ marginBottom: 12 }} onFinish={() => fetchTypes({ current: 1, size: typeQuery.size })}>
            <Form.Item name="name"><Input placeholder="类型名称" allowClear /></Form.Item>
            <Form.Item name="code"><Input placeholder="编码" allowClear /></Form.Item>
            <Button type="primary" htmlType="submit" icon={<SearchOutlined />}>查询</Button>
            <Button icon={<ReloadOutlined />} style={{ marginLeft: 8 }} onClick={() => { typeSearch.resetFields(); fetchTypes({ current: 1, size: typeQuery.size }) }}>重置</Button>
          </Form>
          <Space style={{ marginBottom: 8 }}>
            <Permission permission="system:dict:add">
              <Button type="primary" icon={<PlusOutlined />} onClick={() => openTypeModal(null)}>新增类型</Button>
            </Permission>
          </Space>
          <Table
            rowKey="id"
            size="small"
            loading={typeLoading}
            columns={typeColumns}
            dataSource={types}
            rowSelection={{
              type: 'radio',
              selectedRowKeys: selectedTypeId ? [selectedTypeId] : [],
              onChange: (keys) => setSelectedTypeId(keys[0]),
            }}
            onRow={(row) => ({ onClick: () => setSelectedTypeId(row.id) })}
            pagination={{
              current: typeQuery.current,
              pageSize: typeQuery.size,
              total: typeTotal,
              onChange: (current, size) => fetchTypes({ current, size }),
            }}
          />
        </Col>
        <Col span={14}>
          <Form form={dataSearch} layout="inline" style={{ marginBottom: 12 }} onFinish={() => fetchData({ current: 1, size: dataQuery.size })}>
            <Form.Item name="label"><Input placeholder="标签" allowClear /></Form.Item>
            <Button type="primary" htmlType="submit" icon={<SearchOutlined />}>查询</Button>
          </Form>
          <Space style={{ marginBottom: 8 }}>
            <Permission permission="system:dict:add">
              <Button type="primary" icon={<PlusOutlined />} disabled={!selectedTypeId} onClick={() => openDataModal(null)}>新增字典项</Button>
            </Permission>
            <ErpMasterSyncButton
              type="unit"
              label="同步计量单位"
              onDone={() => {
                fetchTypes()
                fetchData()
              }}
            />
            <span style={{ color: '#888' }}>{selectedTypeId ? '已选类型' : '请选择左侧字典类型'}</span>
          </Space>
          <Table
            rowKey="id"
            size="small"
            loading={dataLoading}
            columns={dataColumns}
            dataSource={dataRows}
            pagination={{
              current: dataQuery.current,
              pageSize: dataQuery.size,
              total: dataTotal,
              onChange: (current, size) => fetchData({ current, size }),
            }}
          />
        </Col>
      </Row>

      <Modal title={editingType ? '编辑字典类型' : '新增字典类型'} open={typeOpen} onCancel={() => setTypeOpen(false)} onOk={submitType} destroyOnClose>
        <Form form={typeForm} layout="vertical">
          <Form.Item name="name" label="名称" rules={[{ required: true }]}><Input /></Form.Item>
          <Form.Item name="code" label="编码" rules={[{ required: true }]}><Input disabled={!!editingType} /></Form.Item>
          <Form.Item name="status" label="状态" rules={[{ required: true }]}>
            <Select options={STATUS_OPTS} />
          </Form.Item>
          <Form.Item name="remark" label="备注"><Input.TextArea rows={2} /></Form.Item>
        </Form>
      </Modal>

      <Modal title={editingData ? '编辑字典项' : '新增字典项'} open={dataOpen} onCancel={() => setDataOpen(false)} onOk={submitData} destroyOnClose>
        <Form form={dataForm} layout="vertical">
          <Form.Item name="label" label="标签" rules={[{ required: true }]}><Input /></Form.Item>
          <Form.Item name="value" label="值" rules={[{ required: true }]}><Input /></Form.Item>
          <Form.Item name="sort" label="排序"><InputNumber style={{ width: '100%' }} /></Form.Item>
          <Form.Item name="isDefault" label="默认">
            <Select options={[{ label: '否', value: 0 }, { label: '是', value: 1 }]} />
          </Form.Item>
          <Form.Item name="status" label="状态" rules={[{ required: true }]}>
            <Select options={STATUS_OPTS} />
          </Form.Item>
          <Form.Item name="remark" label="备注"><Input.TextArea rows={2} /></Form.Item>
        </Form>
      </Modal>
    </div>
  )
}
