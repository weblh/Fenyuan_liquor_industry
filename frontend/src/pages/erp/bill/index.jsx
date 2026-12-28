import { useEffect, useMemo, useState } from 'react'
import {
  Alert, Button, DatePicker, Descriptions, Drawer, Form, Input, InputNumber, Modal, Popconfirm,
  Select, Space, Table, Tag, message,
} from 'antd'
import { ApartmentOutlined, PlusOutlined, ReloadOutlined, SearchOutlined } from '@ant-design/icons'
import { useLocation, useNavigate } from 'react-router-dom'
import dayjs from 'dayjs'
import Permission from '@/components/Permission'
import {
  BILL_LABELS, BILL_TYPE_BY_PATH, billsApi, listAllRecords, partnerApi, productApi, warehouseApi,
} from '@/api/modules/erp'

const STATUS_OPTIONS = [
  { label: '草稿', value: 'DRAFT' },
  { label: '已审', value: 'APPROVED' },
  { label: '过账', value: 'POSTED' },
  { label: '作废', value: 'VOID' },
]

/** 下推目标 billType → 路由 path */
const PATH_BY_BILL_TYPE = Object.fromEntries(
  Object.entries(BILL_TYPE_BY_PATH).map(([path, type]) => [type, path]),
)

const PUSH_DOWN_TARGET = {
  PUR_REQ: 'PUR_ORDER',
  PUR_ORDER: 'PUR_BILL',
  PUR_EST_IN: 'PUR_BILL',
  PUR_BILL: 'PUR_RETURN',
  SALE_ORDER: 'SALE_BILL',
  SALE_BILL: 'SALE_RETURN',
}

function partnerTypeHint(billType) {
  if (String(billType).startsWith('PUR') || billType === 'TRADE_FEE' || billType === 'PUR_FEE_ALLOC') {
    return undefined // 供应商为主，不过滤 BOTH
  }
  if (String(billType).startsWith('SALE')) {
    return undefined
  }
  return undefined
}

export default function ErpBillPage() {
  const location = useLocation()
  const navigate = useNavigate()
  const billType = BILL_TYPE_BY_PATH[location.pathname] || 'PUR_ORDER'
  const title = BILL_LABELS[billType] || billType
  const pushTarget = PUSH_DOWN_TARGET[billType]

  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [total, setTotal] = useState(0)
  const [query, setQuery] = useState({ current: 1, size: 10 })
  const [searchForm] = Form.useForm()
  const [editForm] = Form.useForm()
  const [open, setOpen] = useState(false)
  const [editing, setEditing] = useState(null)
  const [readOnly, setReadOnly] = useState(false)
  const [partners, setPartners] = useState([])
  const [products, setProducts] = useState([])
  const [warehouses, setWarehouses] = useState([])
  const [relOpen, setRelOpen] = useState(false)
  const [relLoading, setRelLoading] = useState(false)
  const [relations, setRelations] = useState(null)

  const loadMasters = async () => {
    try {
      const [p, pr, w] = await Promise.all([
        listAllRecords(partnerApi.list, { partnerType: partnerTypeHint(billType) }),
        listAllRecords(productApi.list),
        listAllRecords(warehouseApi.list, {}, 200),
      ])
      setPartners(p || [])
      setProducts(pr || [])
      setWarehouses(w || [])
    } catch {
      setPartners([])
      setProducts([])
      setWarehouses([])
    }
  }

  const fetchList = async (params = query) => {
    setLoading(true)
    try {
      const res = await billsApi.list({ ...params, billType })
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
    searchForm.resetFields()
    fetchList({ current: 1, size: 10 })
    loadMasters()
  }, [billType])

  const openModal = async (record, viewOnly = false) => {
    setEditing(record || null)
    setReadOnly(viewOnly)
    editForm.resetFields()
    if (record) {
      const detail = await billsApi.detail(record.id)
      editForm.setFieldsValue({
        ...detail,
        billDate: detail.billDate ? dayjs(detail.billDate) : null,
        lines: detail.lines?.length ? detail.lines : [{ qty: 1, price: 0, amount: 0 }],
      })
      setReadOnly(viewOnly || !['DRAFT', 'APPROVED'].includes(detail.status || 'DRAFT'))
    } else {
      editForm.setFieldsValue({
        status: 'DRAFT',
        billDate: dayjs(),
        lines: [{ qty: 1, price: 0, amount: 0, unit: '件' }],
      })
    }
    setOpen(true)
  }

  const onSubmit = async () => {
    if (readOnly) {
      setOpen(false)
      return
    }
    const values = await editForm.validateFields()
    const payload = {
      ...values,
      billType,
      billDate: values.billDate ? values.billDate.format('YYYY-MM-DD') : undefined,
      lines: (values.lines || []).map((line, idx) => ({
        ...line,
        lineNo: idx + 1,
        amount: line.amount ?? Number(line.qty || 0) * Number(line.price || 0),
      })),
    }
    try {
      if (editing) {
        await billsApi.update(editing.id, payload)
        message.success('更新成功')
      } else {
        await billsApi.create(payload)
        message.success('新增成功')
      }
      setOpen(false)
      fetchList()
    } catch {
      // handled
    }
  }

  const onDelete = async (id) => {
    await billsApi.remove(id)
    message.success('删除成功')
    fetchList()
  }

  const onStatus = async (id, status) => {
    await billsApi.changeStatus(id, status)
    message.success(
      status === 'POSTED'
        ? '已过账：已按管家婆口径更新库存（有数量变动的进销单据）与往来'
        : '状态已更新',
    )
    fetchList()
  }

  const openRelations = async (row) => {
    setRelOpen(true)
    setRelLoading(true)
    try {
      const res = await billsApi.relations(row.id)
      setRelations(res)
    } catch {
      setRelations(null)
    } finally {
      setRelLoading(false)
    }
  }

  const jumpBill = (b) => {
    if (!b?.billType) return
    const path = PATH_BY_BILL_TYPE[b.billType]
    if (path) {
      setRelOpen(false)
      navigate(path)
    }
  }

  const onPushDown = async (row) => {
    const created = await billsApi.pushDown(row.id)
    message.success(`已下推生成 ${BILL_LABELS[created.billType] || created.billType} ${created.billNo}`)
    const path = PATH_BY_BILL_TYPE[created.billType]
    if (path) {
      navigate(path)
    } else {
      fetchList()
    }
  }

  const onPickPartner = (id) => {
    const p = partners.find((x) => x.id === id)
    if (p) {
      editForm.setFieldsValue({ partnerId: p.id, partnerName: p.partnerName })
    }
  }

  const onPickWarehouse = (id) => {
    const w = warehouses.find((x) => x.id === id)
    if (w) {
      editForm.setFieldsValue({ warehouseId: w.id, warehouseName: w.warehouseName })
    }
  }

  const onPickWarehouseTo = (id) => {
    const w = warehouses.find((x) => x.id === id)
    if (w) {
      editForm.setFieldsValue({ warehouseToId: w.id, warehouseToName: w.warehouseName })
    }
  }

  const isTransfer = billType === 'STOCK_TRANSFER'
  const isCheck = billType === 'STOCK_CHECK'
  const isFee = billType === 'TRADE_FEE' || billType === 'PUR_FEE_ALLOC'

  const onPickProduct = (fieldName, productId) => {
    const p = products.find((x) => x.id === productId)
    if (!p) return
    const lines = editForm.getFieldValue('lines') || []
    const next = [...lines]
    next[fieldName] = {
      ...next[fieldName],
      productId: p.id,
      productName: p.productName,
      spec: p.spec || next[fieldName]?.spec,
      unit: p.unit || next[fieldName]?.unit || '件',
    }
    editForm.setFieldsValue({ lines: next })
  }

  const statusActions = (row) => {
    const s = row.status || 'DRAFT'
    const actions = []
    actions.push(
      <Button key="rel" type="link" size="small" icon={<ApartmentOutlined />} onClick={() => openRelations(row)}>
        关联
      </Button>,
    )
    if (s === 'DRAFT' || s === 'APPROVED') {
      actions.push(
        <Permission key="edit" code="erp:bill:edit">
          <Button type="link" size="small" onClick={() => openModal(row)}>编辑</Button>
        </Permission>,
      )
    } else {
      actions.push(
        <Button key="view" type="link" size="small" onClick={() => openModal(row, true)}>查看</Button>,
      )
    }
    if (s === 'DRAFT') {
      actions.push(
        <Permission key="approve" code="erp:bill:edit">
          <Button type="link" size="small" onClick={() => onStatus(row.id, 'APPROVED')}>审核</Button>
        </Permission>,
      )
    }
    if (s === 'APPROVED') {
      actions.push(
        <Permission key="post" code="erp:bill:edit">
          <Button type="link" size="small" onClick={() => onStatus(row.id, 'POSTED')}>过账</Button>
        </Permission>,
      )
      actions.push(
        <Permission key="back" code="erp:bill:edit">
          <Button type="link" size="small" onClick={() => onStatus(row.id, 'DRAFT')}>反审</Button>
        </Permission>,
      )
    }
    if (pushTarget && s !== 'VOID') {
      actions.push(
        <Permission key="push" code="erp:bill:add">
          <Popconfirm
            title={`下推为「${BILL_LABELS[pushTarget]}」草稿？`}
            onConfirm={() => onPushDown(row)}
          >
            <Button type="link" size="small">下推</Button>
          </Popconfirm>
        </Permission>,
      )
    }
    if (s !== 'VOID' && s !== 'POSTED') {
      actions.push(
        <Permission key="void" code="erp:bill:edit">
          <Popconfirm title="确认作废？" onConfirm={() => onStatus(row.id, 'VOID')}>
            <Button type="link" size="small">作废</Button>
          </Popconfirm>
        </Permission>,
      )
    }
    if (s === 'POSTED') {
      actions.push(
        <Permission key="void2" code="erp:bill:edit">
          <Popconfirm title="过账单作废后往来一并作废，确认？" onConfirm={() => onStatus(row.id, 'VOID')}>
            <Button type="link" size="small" danger>作废</Button>
          </Popconfirm>
        </Permission>,
      )
    }
    if (s === 'DRAFT' || s === 'VOID') {
      actions.push(
        <Permission key="del" code="erp:bill:delete">
          <Popconfirm title="确认删除？" onConfirm={() => onDelete(row.id)}>
            <Button type="link" size="small" danger>删除</Button>
          </Popconfirm>
        </Permission>,
      )
    }
    return actions
  }

  const columns = useMemo(() => [
    { title: '单号', dataIndex: 'billNo', width: 180 },
    { title: '日期', dataIndex: 'billDate', width: 120 },
    { title: '期间', dataIndex: 'bizPeriod', width: 100 },
    { title: '往来单位', dataIndex: 'partnerName', ellipsis: true },
    { title: '仓库', dataIndex: 'warehouseName', width: 120 },
    { title: '数量', dataIndex: 'totalQty', width: 90 },
    { title: '金额', dataIndex: 'totalAmount', width: 110 },
    {
      title: '状态',
      dataIndex: 'status',
      width: 90,
      render: (v) => {
        const color = v === 'POSTED' ? 'green' : v === 'APPROVED' ? 'blue' : v === 'VOID' ? 'default' : 'orange'
        return <Tag color={color}>{STATUS_OPTIONS.find((s) => s.value === v)?.label || v}</Tag>
      },
    },
    { title: '上游单号', dataIndex: 'refBillNo', width: 140, ellipsis: true },
    { title: '源单号', dataIndex: 'sourceBillNo', width: 140, ellipsis: true },
    {
      title: '操作',
      width: 320,
      fixed: 'right',
      render: (_, row) => <Space wrap>{statusActions(row)}</Space>,
    },
  ], [pushTarget, partners])

  return (
    <div>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message={`${title}（账套：广东汾源酒业有限公司）`}
        description={
          pushTarget
            ? `管家婆 → 本系统只读同步；可下推为「${BILL_LABELS[pushTarget]}」。凡进销有数量变动的单据过账后：往来勾稽 + 库存台账同步变动。`
            : '管家婆 → 本系统只读同步；禁止反写。进销有数量变动（采购单/退货、销售单/退货、出入库等）过账后驱动库存。'
        }
      />
      <Form
        form={searchForm}
        layout="inline"
        style={{ marginBottom: 12 }}
        onFinish={(v) => fetchList({ ...query, current: 1, ...v })}
      >
        <Form.Item name="billNo"><Input allowClear placeholder="单号" /></Form.Item>
        <Form.Item name="partnerName"><Input allowClear placeholder="往来单位" /></Form.Item>
        <Form.Item name="status">
          <Select allowClear placeholder="状态" style={{ width: 120 }} options={STATUS_OPTIONS} />
        </Form.Item>
        <Form.Item>
          <Space>
            <Button type="primary" htmlType="submit" icon={<SearchOutlined />}>查询</Button>
            <Button icon={<ReloadOutlined />} onClick={() => { searchForm.resetFields(); fetchList({ current: 1, size: 10 }) }}>重置</Button>
            <Permission code="erp:bill:add">
              <Button type="primary" icon={<PlusOutlined />} onClick={() => openModal()}>新增</Button>
            </Permission>
          </Space>
        </Form.Item>
      </Form>
      <Table
        rowKey="id"
        loading={loading}
        columns={columns}
        dataSource={data}
        scroll={{ x: 1400 }}
        pagination={{
          current: query.current,
          pageSize: query.size,
          total,
          onChange: (current, size) => fetchList({ ...query, current, size }),
        }}
      />
      <Drawer
        title="单据关联关系"
        width={720}
        open={relOpen}
        onClose={() => setRelOpen(false)}
        destroyOnClose
      >
        {relLoading && <div>加载中…</div>}
        {!relLoading && relations && (
          <>
            <Alert
              type="info"
              showIcon
              style={{ marginBottom: 12 }}
              message="录入后跨表关联"
              description={(relations.notes || []).join('；')}
            />
            <Descriptions size="small" bordered column={1} style={{ marginBottom: 16 }}>
              <Descriptions.Item label="本单">
                {relations.bill?.billType} {relations.bill?.billNo} / {relations.bill?.status}
              </Descriptions.Item>
              <Descriptions.Item label="客商">
                {relations.partner
                  ? `${relations.partner.partnerName} (#${relations.partner.id})`
                  : relations.bill?.partnerName || '-'}
              </Descriptions.Item>
              <Descriptions.Item label="仓库">
                {relations.warehouse
                  ? `${relations.warehouse.warehouseName} (#${relations.warehouse.id})`
                  : relations.bill?.warehouseName || '-'}
              </Descriptions.Item>
              <Descriptions.Item label="存货主档">
                {(relations.products || []).map((p) => `${p.productName}(#${p.id})`).join('、') || '-'}
              </Descriptions.Item>
              <Descriptions.Item label="上游单">
                {relations.upstream ? (
                  <Button type="link" size="small" onClick={() => jumpBill(relations.upstream)}>
                    {relations.upstream.billType} {relations.upstream.billNo}
                  </Button>
                ) : '-'}
              </Descriptions.Item>
            </Descriptions>
            <strong>下游单据</strong>
            <Table
              size="small"
              rowKey="id"
              pagination={false}
              style={{ marginBottom: 16, marginTop: 8 }}
              dataSource={relations.downstream || []}
              columns={[
                { title: '类型', dataIndex: 'billType', width: 110, render: (v) => BILL_LABELS[v] || v },
                { title: '单号', dataIndex: 'billNo' },
                { title: '状态', dataIndex: 'status', width: 80 },
                {
                  title: '操作',
                  width: 80,
                  render: (_, r) => <Button type="link" size="small" onClick={() => jumpBill(r)}>打开</Button>,
                },
              ]}
            />
            <strong>往来勾稽</strong>
            <Table
              size="small"
              rowKey="id"
              pagination={false}
              style={{ marginBottom: 16, marginTop: 8 }}
              dataSource={relations.arapBills || []}
              columns={[
                { title: '往来类型', dataIndex: 'arapType', width: 120 },
                { title: '单号', dataIndex: 'billNo' },
                { title: '金额', dataIndex: 'amount', width: 100 },
                { title: '状态', dataIndex: 'status', width: 80 },
              ]}
            />
            <strong>库存台账</strong>
            <Table
              size="small"
              rowKey="id"
              pagination={false}
              style={{ marginTop: 8 }}
              dataSource={relations.stockLedgers || []}
              columns={[
                { title: '存货', dataIndex: 'productName' },
                { title: '仓库', dataIndex: 'warehouseName', width: 100 },
                { title: '方向', dataIndex: 'direction', width: 70 },
                { title: '数量Δ', dataIndex: 'qtyDelta', width: 90 },
                { title: '金额Δ', dataIndex: 'amountDelta', width: 90 },
                { title: '状态', dataIndex: 'status', width: 80 },
              ]}
            />
          </>
        )}
      </Drawer>
      <Modal
        title={`${editing ? (readOnly ? '查看' : '编辑') : '新增'}${title}`}
        open={open}
        onCancel={() => setOpen(false)}
        onOk={onSubmit}
        okButtonProps={{ disabled: readOnly }}
        okText={readOnly ? '关闭' : '确定'}
        width={960}
        destroyOnClose
      >
        <Form form={editForm} layout="vertical" disabled={readOnly}>
          <Space wrap style={{ width: '100%' }} size="middle">
            <Form.Item name="billNo" label="单号" style={{ width: 220 }}>
              <Input placeholder="留空自动生成" />
            </Form.Item>
            <Form.Item name="billDate" label="日期" rules={[{ required: true }]} style={{ width: 180 }}>
              <DatePicker style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="bizPeriod" label="业务期间" style={{ width: 140 }}>
              <Input placeholder="yyyy-MM" />
            </Form.Item>
            <Form.Item name="status" label="状态" style={{ width: 140 }}>
              <Select options={STATUS_OPTIONS} disabled />
            </Form.Item>
          </Space>
          <Space wrap style={{ width: '100%' }} size="middle">
            <Form.Item name="partnerId" label="往来单位" style={{ width: 280 }}>
              <Select
                showSearch
                allowClear
                optionFilterProp="label"
                placeholder="选择客商档案"
                options={partners.map((p) => ({
                  value: p.id,
                  label: `${p.partnerName}${p.partnerCode ? ` (${p.partnerCode})` : ''}`,
                }))}
                onChange={onPickPartner}
              />
            </Form.Item>
            <Form.Item name="partnerName" hidden><Input /></Form.Item>
            <Form.Item name="warehouseId" label={isTransfer ? '出仓' : '仓库'} style={{ width: 200 }}>
              <Select
                showSearch
                allowClear
                optionFilterProp="label"
                placeholder={isTransfer ? '调出仓库' : '选择仓库'}
                options={warehouses.map((w) => ({
                  value: w.id,
                  label: w.warehouseName,
                }))}
                onChange={onPickWarehouse}
              />
            </Form.Item>
            <Form.Item name="warehouseName" hidden><Input /></Form.Item>
            {isTransfer && (
              <>
                <Form.Item name="warehouseToId" label="入仓" style={{ width: 200 }} rules={[{ required: true, message: '调拨需入仓' }]}>
                  <Select
                    showSearch
                    allowClear
                    optionFilterProp="label"
                    placeholder="调入仓库"
                    options={warehouses.map((w) => ({
                      value: w.id,
                      label: w.warehouseName,
                    }))}
                    onChange={onPickWarehouseTo}
                  />
                </Form.Item>
                <Form.Item name="warehouseToName" hidden><Input /></Form.Item>
              </>
            )}
            <Form.Item name="refBillNo" label="上游单号" style={{ width: 180 }}>
              <Input placeholder="下推自动带出" />
            </Form.Item>
            <Form.Item name="sourceBillNo" label="源单号" style={{ width: 180 }}>
              <Input placeholder="管家婆单号" />
            </Form.Item>
            <Form.Item name="kingdeeVoucherNo" label="金蝶凭证号" style={{ width: 180 }}>
              <Input placeholder="S8衔接登记" />
            </Form.Item>
          </Space>
          {isCheck && (
            <Alert
              type="warning"
              showIcon
              style={{ marginBottom: 12 }}
              message="盘点过账：行数量=实盘数量；系统按「实盘−当前余额」写入库存差额。"
            />
          )}
          {isFee && (
            <Alert
              type="warning"
              showIcon
              style={{ marginBottom: 12 }}
              message="费用过账：上游单号填采购单号；按采购行金额权重分摊到库存成本（数量不变、金额+）。"
            />
          )}
          <Form.Item name="remark" label="备注"><Input.TextArea rows={2} /></Form.Item>
          <Form.List name="lines">
            {(fields, { add, remove }) => (
              <>
                <div style={{ marginBottom: 8, display: 'flex', justifyContent: 'space-between' }}>
                  <strong>明细行</strong>
                  {!readOnly && (
                    <Button type="dashed" onClick={() => add({ qty: 1, price: 0, unit: '件' })}>加行</Button>
                  )}
                </div>
                {fields.map((field) => (
                  <Space key={field.key} align="baseline" wrap style={{ display: 'flex', marginBottom: 8 }}>
                    <Form.Item {...field} name={[field.name, 'productId']}>
                      <Select
                        showSearch
                        allowClear
                        optionFilterProp="label"
                        placeholder="选存货"
                        style={{ width: 180 }}
                        options={products.map((p) => ({
                          value: p.id,
                          label: p.productCode ? `${p.productName}（${p.productCode}）` : p.productName,
                        }))}
                        onChange={(id) => onPickProduct(field.name, id)}
                      />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'productName']} rules={[{ required: true, message: '品名' }]}>
                      <Input placeholder="品名" style={{ width: 140 }} />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'spec']}>
                      <Input placeholder="规格" style={{ width: 100 }} />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'unit']}>
                      <Input placeholder="单位" style={{ width: 70 }} />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'qty']} rules={[{ required: true }]}>
                      <InputNumber placeholder="数量" style={{ width: 100 }} />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'price']}>
                      <InputNumber placeholder="单价" style={{ width: 100 }} />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'amount']}>
                      <InputNumber placeholder="金额" style={{ width: 110 }} />
                    </Form.Item>
                    {!readOnly && (
                      <Button type="link" danger onClick={() => remove(field.name)}>删</Button>
                    )}
                  </Space>
                ))}
              </>
            )}
          </Form.List>
        </Form>
      </Modal>
    </div>
  )
}
