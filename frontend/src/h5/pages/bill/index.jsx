import { useEffect, useMemo, useState } from 'react'
import {
  Button, DatePicker, Form, Input, InputNumber, Modal, Select, Spin, Tag, message,
} from 'antd'
import { DeleteOutlined, PlusOutlined } from '@ant-design/icons'
import { useLocation, useNavigate, useParams } from 'react-router-dom'
import dayjs from 'dayjs'
import {
  BILL_LABELS, BILL_TYPE_BY_PATH, billsApi, partnerApi, productApi, warehouseApi,
} from '@/api/modules/erp'
import H5ListToolbar from '@/h5/components/H5ListToolbar'
import H5ListCard from '@/h5/components/H5ListCard'
import H5Fab from '@/h5/components/H5Fab'
import H5FormPage from '@/h5/components/H5FormPage'
import { buildH5BizMoreItems } from '@/h5/utils/moreItems'
import { h5OpenDetail, h5OpenForm } from '@/h5/utils/nav'
import { h5ListPath, h5ToPcPath } from '@/h5/utils/routePath'
import usePermission from '@/hooks/usePermission'

const STATUS_OPTIONS = [
  { label: '草稿', value: 'DRAFT' },
  { label: '已审', value: 'APPROVED' },
  { label: '过账', value: 'POSTED' },
  { label: '作废', value: 'VOID' },
]

const STATUS_COLOR = {
  DRAFT: 'orange',
  APPROVED: 'blue',
  POSTED: 'green',
  VOID: 'default',
}

const PUSH_DOWN_TARGET = {
  PUR_REQ: 'PUR_ORDER',
  PUR_ORDER: 'PUR_BILL',
  PUR_EST_IN: 'PUR_BILL',
  PUR_BILL: 'PUR_RETURN',
  SALE_ORDER: 'SALE_BILL',
  SALE_BILL: 'SALE_RETURN',
}

function useBillMeta() {
  const location = useLocation()
  const listPath = h5ListPath(location.pathname)
  const pcPath = h5ToPcPath(listPath)
  const billType = BILL_TYPE_BY_PATH[pcPath] || 'PUR_ORDER'
  const title = BILL_LABELS[billType] || billType
  return { listPath, billType, title }
}

export function H5BillList() {
  const navigate = useNavigate()
  const { listPath, billType, title } = useBillMeta()
  const { hasPerm } = usePermission()
  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [keyword, setKeyword] = useState('')

  const canAdd = hasPerm('erp:bill:add')
  const canEdit = hasPerm('erp:bill:edit')
  const canDelete = hasPerm('erp:bill:delete')
  const pushTarget = PUSH_DOWN_TARGET[billType]

  const fetchList = async () => {
    setLoading(true)
    try {
      const res = await billsApi.list({
        current: 1,
        size: 50,
        billType,
        billNo: keyword || undefined,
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
  }, [billType])

  const onStatus = async (id, status) => {
    await billsApi.changeStatus(id, status)
    message.success('状态已更新')
    fetchList()
  }

  const moreItems = useMemo(
    () => buildH5BizMoreItems([{ key: 'reload', label: '刷新', onClick: fetchList }]),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [billType, keyword],
  )

  return (
    <div className="h5-page">
      <H5ListToolbar
        keyword={keyword}
        onKeywordChange={setKeyword}
        onSearch={fetchList}
        placeholder="搜索单号"
        moreItems={moreItems}
      />
      <Spin spinning={loading}>
        {!data.length && !loading ? (
          <div className="h5-empty-tip">暂无{title}</div>
        ) : (
          data.map((row) => {
            const s = row.status || 'DRAFT'
            const actions = [
              {
                key: 'detail',
                label: '详情',
                type: 'primary',
                onClick: () => h5OpenDetail(navigate, listPath, row.id, { title: `${title}详情` }),
              },
            ]
            if (canEdit && (s === 'DRAFT' || s === 'APPROVED')) {
              actions.unshift({
                key: 'edit',
                label: '编辑',
                onClick: () => h5OpenForm(navigate, listPath, { id: row.id, title: `编辑${title}` }),
              })
            }
            if (canEdit && s === 'DRAFT') {
              actions.push({
                key: 'approve',
                label: '审核',
                onClick: () => onStatus(row.id, 'APPROVED'),
              })
            }
            if (canEdit && s === 'APPROVED') {
              actions.push({
                key: 'post',
                label: '过账',
                onClick: () => onStatus(row.id, 'POSTED'),
              })
            }
            if (canAdd && pushTarget && s !== 'VOID') {
              actions.push({
                key: 'push',
                label: '下推',
                onClick: () => {
                  Modal.confirm({
                    title: `下推为「${BILL_LABELS[pushTarget]}」？`,
                    onOk: async () => {
                      const created = await billsApi.pushDown(row.id)
                      message.success(`已生成 ${created.billNo}`)
                      fetchList()
                    },
                  })
                },
              })
            }
            if (canDelete && (s === 'DRAFT' || s === 'VOID')) {
              actions.push({
                key: 'del',
                label: '删除',
                danger: true,
                onClick: () => {
                  Modal.confirm({
                    title: '确认删除？',
                    onOk: async () => {
                      await billsApi.remove(row.id)
                      message.success('已删除')
                      fetchList()
                    },
                  })
                },
              })
            }
            return (
              <H5ListCard
                key={row.id}
                title={row.billNo || `#${row.id}`}
                tags={[
                  {
                    key: 'status',
                    label: STATUS_OPTIONS.find((x) => x.value === s)?.label || s,
                    color: STATUS_COLOR[s] || 'default',
                  },
                ]}
                fields={[
                  { label: '日期', value: row.billDate },
                  { label: '往来', value: row.partnerName },
                  { label: '仓库', value: row.warehouseName },
                  { label: '金额', value: row.totalAmount },
                ]}
                actions={actions}
              />
            )
          })
        )}
      </Spin>
      {canAdd ? (
        <H5Fab onClick={() => h5OpenForm(navigate, listPath, { title: `新增${title}` })} />
      ) : null}
    </div>
  )
}

export function H5BillForm() {
  const { id } = useParams()
  const navigate = useNavigate()
  const { billType, title } = useBillMeta()
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(!!id)
  const [submitting, setSubmitting] = useState(false)
  const [partners, setPartners] = useState([])
  const [products, setProducts] = useState([])
  const [warehouses, setWarehouses] = useState([])
  const isTransfer = billType === 'STOCK_TRANSFER'

  useEffect(() => {
    Promise.all([
      partnerApi.list({ current: 1, size: 500 }),
      productApi.list({ current: 1, size: 500 }),
      warehouseApi.list({ current: 1, size: 200 }),
    ]).then(([p, pr, w]) => {
      setPartners(p?.records || [])
      setProducts(pr?.records || [])
      setWarehouses(w?.records || [])
    }).catch(() => {})
  }, [])

  useEffect(() => {
    if (!id) {
      form.setFieldsValue({
        status: 'DRAFT',
        billDate: dayjs(),
        lines: [{ qty: 1, price: 0, amount: 0, unit: '件' }],
      })
      return
    }
    let cancelled = false
    ;(async () => {
      setLoading(true)
      try {
        const detail = await billsApi.detail(id)
        if (!cancelled) {
          form.setFieldsValue({
            ...detail,
            billDate: detail.billDate ? dayjs(detail.billDate) : null,
            lines: detail.lines?.length ? detail.lines : [{ qty: 1, price: 0 }],
          })
        }
      } finally {
        if (!cancelled) setLoading(false)
      }
    })()
    return () => {
      cancelled = true
    }
  }, [id])

  const onPickPartner = (pid) => {
    const p = partners.find((x) => x.id === pid)
    if (p) form.setFieldsValue({ partnerId: p.id, partnerName: p.partnerName })
  }

  const onPickWarehouse = (wid, field = 'from') => {
    const w = warehouses.find((x) => x.id === wid)
    if (!w) return
    if (field === 'to') {
      form.setFieldsValue({ warehouseToId: w.id, warehouseToName: w.warehouseName })
    } else {
      form.setFieldsValue({ warehouseId: w.id, warehouseName: w.warehouseName })
    }
  }

  const onPickProduct = (index, productId) => {
    const p = products.find((x) => x.id === productId)
    if (!p) return
    const lines = [...(form.getFieldValue('lines') || [])]
    lines[index] = {
      ...lines[index],
      productId: p.id,
      productName: p.productName,
      spec: p.spec || lines[index]?.spec,
      unit: p.unit || lines[index]?.unit || '件',
    }
    form.setFieldsValue({ lines })
  }

  const onSubmit = async () => {
    const values = await form.validateFields()
    setSubmitting(true)
    try {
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
      if (id) {
        await billsApi.update(id, payload)
        message.success('更新成功')
      } else {
        await billsApi.create(payload)
        message.success('新增成功')
      }
      navigate(-1)
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <H5FormPage submitting={submitting} onCancel={() => navigate(-1)} onSubmit={onSubmit}>
      <Spin spinning={loading}>
        <Form form={form} layout="vertical">
          <Form.Item name="billNo" label="单号">
            <Input placeholder="可空，保存后生成" />
          </Form.Item>
          <Form.Item name="billDate" label="日期" rules={[{ required: true, message: '请选择日期' }]}>
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item label="往来单位">
            <Select
              showSearch
              optionFilterProp="label"
              allowClear
              options={partners.map((p) => ({ value: p.id, label: p.partnerName }))}
              onChange={onPickPartner}
              placeholder="选择客商"
            />
          </Form.Item>
          <Form.Item name="partnerId" hidden><Input /></Form.Item>
          <Form.Item name="partnerName" hidden><Input /></Form.Item>
          <Form.Item label="仓库">
            <Select
              showSearch
              optionFilterProp="label"
              allowClear
              options={warehouses.map((w) => ({ value: w.id, label: w.warehouseName }))}
              onChange={(v) => onPickWarehouse(v, 'from')}
              placeholder="选择仓库"
            />
          </Form.Item>
          <Form.Item name="warehouseId" hidden><Input /></Form.Item>
          <Form.Item name="warehouseName" hidden><Input /></Form.Item>
          {isTransfer ? (
            <>
              <Form.Item label="调入仓库">
                <Select
                  showSearch
                  optionFilterProp="label"
                  allowClear
                  options={warehouses.map((w) => ({ value: w.id, label: w.warehouseName }))}
                  onChange={(v) => onPickWarehouse(v, 'to')}
                  placeholder="调入仓库"
                />
              </Form.Item>
              <Form.Item name="warehouseToId" hidden><Input /></Form.Item>
              <Form.Item name="warehouseToName" hidden><Input /></Form.Item>
            </>
          ) : null}
          <Form.Item name="remark" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Form.Item name="status" hidden><Input /></Form.Item>

          <div className="h5-section-title">明细行</div>
          <Form.List name="lines">
            {(fields, { add, remove }) => (
              <>
                {fields.map((field, index) => (
                  <div key={field.key} className="h5-list-card">
                    <Form.Item {...field} name={[field.name, 'productId']} label="存货" rules={[{ required: true, message: '请选存货' }]}>
                      <Select
                        showSearch
                        optionFilterProp="label"
                        options={products.map((p) => ({ value: p.id, label: p.productName }))}
                        onChange={(v) => onPickProduct(index, v)}
                        placeholder="选择存货"
                      />
                    </Form.Item>
                    <Form.Item {...field} name={[field.name, 'productName']} hidden><Input /></Form.Item>
                    <div className="h5-list-card__grid">
                      <Form.Item {...field} name={[field.name, 'qty']} label="数量" rules={[{ required: true }]}>
                        <InputNumber style={{ width: '100%' }} min={0} />
                      </Form.Item>
                      <Form.Item {...field} name={[field.name, 'price']} label="单价">
                        <InputNumber style={{ width: '100%' }} min={0} precision={2} />
                      </Form.Item>
                      <Form.Item {...field} name={[field.name, 'unit']} label="单位">
                        <Input />
                      </Form.Item>
                      <Form.Item {...field} name={[field.name, 'spec']} label="规格">
                        <Input />
                      </Form.Item>
                    </div>
                    {fields.length > 1 ? (
                      <Button danger block icon={<DeleteOutlined />} onClick={() => remove(field.name)}>
                        删除行
                      </Button>
                    ) : null}
                  </div>
                ))}
                <Button block type="dashed" icon={<PlusOutlined />} onClick={() => add({ qty: 1, price: 0, unit: '件' })}>
                  添加明细
                </Button>
              </>
            )}
          </Form.List>
        </Form>
      </Spin>
    </H5FormPage>
  )
}

export function H5BillDetail() {
  const { id } = useParams()
  const navigate = useNavigate()
  const { listPath, title } = useBillMeta()
  const [loading, setLoading] = useState(true)
  const [row, setRow] = useState(null)
  const { hasPerm } = usePermission()

  useEffect(() => {
    let cancelled = false
    ;(async () => {
      setLoading(true)
      try {
        const detail = await billsApi.detail(id)
        if (!cancelled) setRow(detail)
      } finally {
        if (!cancelled) setLoading(false)
      }
    })()
    return () => {
      cancelled = true
    }
  }, [id])

  const s = row?.status || 'DRAFT'

  return (
    <H5FormPage
      footer={
        <div className="h5-form-page__footer">
          <Button onClick={() => navigate(-1)}>返回</Button>
          {hasPerm('erp:bill:edit') && (s === 'DRAFT' || s === 'APPROVED') ? (
            <Button
              type="primary"
              onClick={() => h5OpenForm(navigate, listPath, { id, title: `编辑${title}` })}
            >
              编辑
            </Button>
          ) : null}
        </div>
      }
    >
      <Spin spinning={loading}>
        {row ? (
          <>
            <div className="h5-list-card">
              <div className="h5-list-card__head">
                <h3 className="h5-list-card__title">{row.billNo}</h3>
                <Tag color={STATUS_COLOR[s]}>
                  {STATUS_OPTIONS.find((x) => x.value === s)?.label || s}
                </Tag>
              </div>
              <div className="h5-list-card__grid">
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">日期</span>
                  <div className="h5-list-card__value">{row.billDate || '—'}</div>
                </div>
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">往来</span>
                  <div className="h5-list-card__value">{row.partnerName || '—'}</div>
                </div>
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">仓库</span>
                  <div className="h5-list-card__value">{row.warehouseName || '—'}</div>
                </div>
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">金额</span>
                  <div className="h5-list-card__value">{row.totalAmount ?? '—'}</div>
                </div>
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">数量</span>
                  <div className="h5-list-card__value">{row.totalQty ?? '—'}</div>
                </div>
                <div className="h5-list-card__field">
                  <span className="h5-list-card__label">备注</span>
                  <div className="h5-list-card__value">{row.remark || '—'}</div>
                </div>
              </div>
            </div>
            <h2 className="h5-section-title">明细</h2>
            {(row.lines || []).map((line, idx) => (
              <div key={line.id || idx} className="h5-list-card">
                <h3 className="h5-list-card__title">{line.productName || `行${idx + 1}`}</h3>
                <div className="h5-list-card__grid">
                  <div className="h5-list-card__field">
                    <span className="h5-list-card__label">数量</span>
                    <div className="h5-list-card__value">{line.qty}</div>
                  </div>
                  <div className="h5-list-card__field">
                    <span className="h5-list-card__label">单价</span>
                    <div className="h5-list-card__value">{line.price}</div>
                  </div>
                  <div className="h5-list-card__field">
                    <span className="h5-list-card__label">金额</span>
                    <div className="h5-list-card__value">{line.amount}</div>
                  </div>
                  <div className="h5-list-card__field">
                    <span className="h5-list-card__label">单位</span>
                    <div className="h5-list-card__value">{line.unit || '—'}</div>
                  </div>
                </div>
              </div>
            ))}
          </>
        ) : (
          !loading && <div className="h5-empty-tip">未找到单据</div>
        )}
      </Spin>
    </H5FormPage>
  )
}

export function billRoute(path, title) {
  return {
    path,
    title,
    h5Element: <H5BillList />,
    formElement: <H5BillForm />,
    detailElement: <H5BillDetail />,
  }
}
