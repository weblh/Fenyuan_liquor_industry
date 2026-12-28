import { useEffect, useMemo, useRef, useState } from 'react'
import {
  Button, Checkbox, DatePicker, Form, Input, InputNumber, Modal, Popconfirm, Select, Space, Table, Tag, TreeSelect, message,
} from 'antd'
import {
  CheckOutlined, DeleteOutlined, PlusOutlined, ReloadOutlined, SaveOutlined,
  SearchOutlined, FileSearchOutlined, AuditOutlined, PlusCircleOutlined, MinusCircleOutlined,
} from '@ant-design/icons'
import dayjs from 'dayjs'
import Permission from '@/components/Permission'
import {
  billsApi, commonRemarkApi, employeeApi, listAllRecords, partnerApi, productApi, productPriceApi,
  settleMethodApi, warehouseApi,
} from '@/api/modules/erp'
import { dictDataApi } from '@/api/modules/dict'
import { getDeptList } from '@/api/modules/dept'
import styles from './bill.module.css'

function toDeptTreeData(nodes = []) {
  return (nodes || []).map((n) => ({
    title: n.name,
    value: n.name,
    key: n.id,
    children: n.children?.length ? toDeptTreeData(n.children) : undefined,
  }))
}

const BILL_TYPE = 'PUR_BILL'
const DEFAULT_ROWS = 15
const STATUS_MAP = {
  DRAFT: { label: '草稿', color: 'orange' },
  APPROVED: { label: '已审', color: 'blue' },
  POSTED: { label: '过账', color: 'green' },
  VOID: { label: '作废', color: 'default' },
}

const DATE_PRESETS = [
  { label: '本年', value: 'thisYear' },
  { label: '上年', value: 'lastYear' },
  { label: '本季', value: 'thisQuarter' },
  { label: '上季', value: 'lastQuarter' },
  { label: '本月', value: 'thisMonth' },
  { label: '上月', value: 'lastMonth' },
  { label: '本周', value: 'thisWeek' },
  { label: '上周', value: 'lastWeek' },
  { label: '今日', value: 'today' },
  { label: '昨日', value: 'yesterday' },
  { label: '自定义', value: 'custom' },
]

let lineSeq = 0
const nextKey = () => `L${Date.now()}_${++lineSeq}`

function emptyLine(warehouse) {
  return {
    _key: nextKey(),
    productId: undefined,
    productCode: '',
    productName: '',
    warehouseId: warehouse?.id,
    warehouseName: warehouse?.warehouseName || '',
    unit: '',
    qty: undefined,
    price: undefined,
    amount: undefined,
    taxAmount: undefined,
    remark: '',
  }
}

function createEmptyLines(n = DEFAULT_ROWS, warehouse) {
  return Array.from({ length: n }, () => emptyLine(warehouse))
}

function padLines(lines, warehouse) {
  const list = (lines || []).map((line) => ({
    _key: nextKey(),
    productId: line.productId,
    productCode: line.productCode || '',
    productName: line.productName || '',
    warehouseId: line.warehouseId ?? warehouse?.id,
    warehouseName: line.warehouseName || warehouse?.warehouseName || '',
    unit: line.unit || '',
    qty: line.qty,
    price: line.price,
    amount: line.amount,
    taxAmount: line.taxAmount,
    remark: line.remark || '',
  }))
  while (list.length < DEFAULT_ROWS) {
    list.push(emptyLine(warehouse))
  }
  return list
}

function quarterRange(base) {
  const q = Math.floor(base.month() / 3)
  const start = base.month(q * 3).startOf('month')
  const end = base.month(q * 3 + 2).endOf('month')
  return [start, end]
}

function resolveDateRange(preset, customRange) {
  const now = dayjs()
  switch (preset) {
    case 'thisYear':
      return [now.startOf('year'), now.endOf('year')]
    case 'lastYear': {
      const y = now.subtract(1, 'year')
      return [y.startOf('year'), y.endOf('year')]
    }
    case 'thisQuarter':
      return quarterRange(now)
    case 'lastQuarter':
      return quarterRange(now.subtract(3, 'month'))
    case 'thisMonth':
      return [now.startOf('month'), now.endOf('month')]
    case 'lastMonth': {
      const m = now.subtract(1, 'month')
      return [m.startOf('month'), m.endOf('month')]
    }
    case 'thisWeek':
      return [now.startOf('week'), now.endOf('week')]
    case 'lastWeek': {
      const w = now.subtract(1, 'week')
      return [w.startOf('week'), w.endOf('week')]
    }
    case 'today':
      return [now.startOf('day'), now.endOf('day')]
    case 'yesterday': {
      const d = now.subtract(1, 'day')
      return [d.startOf('day'), d.endOf('day')]
    }
    case 'custom':
      return customRange || [null, null]
    default:
      return [now.startOf('year'), now.endOf('year')]
  }
}

function lineAmount(qty, price, amount) {
  if (amount != null && amount !== '') return Number(amount)
  return Number(qty || 0) * Number(price || 0)
}

/** 1 该单位 = factor × 基本单位；辅助单位用 unitRate1 */
function unitFactor(product, unit) {
  if (!product || !unit) return 1
  const base = product.unit || ''
  const aux = product.auxUnit1 || ''
  const rate = Number(product.unitRate1)
  if (unit === base) return 1
  if (aux && unit === aux && rate > 0) return rate
  return 1
}

function productUnitOptions(product, globalUnits) {
  const opts = []
  const push = (u) => {
    if (!u || opts.some((x) => x.value === u)) return
    opts.push({ value: u, label: u })
  }
  if (product?.unit) push(product.unit)
  if (product?.auxUnit1) push(product.auxUnit1)
  if (!opts.length) {
    ;(globalUnits || []).forEach((u) => push(u.value || u.label))
  }
  return opts
}

function convertLineUnit(product, qty, price, fromUnit, toUnit) {
  if (!toUnit || fromUnit === toUnit) {
    return { qty, price, unit: toUnit || fromUnit }
  }
  const fromF = unitFactor(product, fromUnit)
  const toF = unitFactor(product, toUnit)
  const q0 = Number(qty)
  const p0 = Number(price)
  const hasQty = Number.isFinite(q0) && qty !== undefined && qty !== null && qty !== ''
  const hasPrice = Number.isFinite(p0) && price !== undefined && price !== null && price !== ''
  const nextQty = hasQty ? Number(((q0 * fromF) / toF).toFixed(6)) : qty
  const nextPrice = hasPrice ? Number(((p0 * toF) / fromF).toFixed(6)) : price
  return { qty: nextQty, price: nextPrice, unit: toUnit }
}

function pickPurchasePrice(prices, productCode, unit) {
  if (!productCode || !Array.isArray(prices)) return undefined
  const rows = prices.filter((x) => x.productCode === productCode)
  const exact = rows.find((x) => x.unit === unit && x.lastPurchasePrice != null)
  if (exact) return Number(exact.lastPurchasePrice)
  const any = rows.find((x) => x.lastPurchasePrice != null)
  return any ? Number(any.lastPurchasePrice) : undefined
}

function isFilledLine(line) {
  return !!(line.productId || (line.productName && String(line.productName).trim()) || Number(line.qty || 0))
}

export default function PurchaseBillPage() {
  const [headerForm] = Form.useForm()
  const [queryForm] = Form.useForm()
  const [lines, setLines] = useState(() => createEmptyLines())
  const [editingId, setEditingId] = useState(null)
  const [status, setStatus] = useState('DRAFT')
  const [billNo, setBillNo] = useState('')
  const [saving, setSaving] = useState(false)
  const [partners, setPartners] = useState([])
  const [products, setProducts] = useState([])
  const [warehouses, setWarehouses] = useState([])
  const [employees, setEmployees] = useState([])
  const [settleMethods, setSettleMethods] = useState([])
  const [units, setUnits] = useState([])
  const [productPrices, setProductPrices] = useState([])
  const [remarks, setRemarks] = useState([])
  const [lineRemarks, setLineRemarks] = useState([])
  const [deptTree, setDeptTree] = useState([])
  const [remarkOpen, setRemarkOpen] = useState(false)
  const [remarkFilter, setRemarkFilter] = useState('')
  const [selectedRemarkId, setSelectedRemarkId] = useState(null)
  const [pickerOpen, setPickerOpen] = useState(false)
  const [queryOpen, setQueryOpen] = useState(false)
  const [pickerLoading, setPickerLoading] = useState(false)
  const [pickerRows, setPickerRows] = useState([])
  const [pickerTotal, setPickerTotal] = useState(0)
  const [pickerQuery, setPickerQuery] = useState({ current: 1, size: 20 })
  const [selectedPickerId, setSelectedPickerId] = useState(null)
  const [datePreset, setDatePreset] = useState('thisYear')
  const [saveQueryTime, setSaveQueryTime] = useState(true)
  const readOnly = !['DRAFT', 'APPROVED'].includes(status) && !!editingId
  const headerWarehouseId = Form.useWatch('warehouseId', headerForm)
  const watchedBillDate = Form.useWatch('billDate', headerForm)
  const skipWarehouseSync = useRef(false)

  const loadMasters = async () => {
    const safe = async (fn, fallback) => {
      try {
        return await fn()
      } catch {
        return fallback
      }
    }
    const [p, pr, w, e, sm, unitList, priceRows, remarkList, lineRemarkList, depts] = await Promise.all([
      safe(() => listAllRecords(partnerApi.list, { partnerType: 'SUPPLIER' }), []),
      safe(() => listAllRecords(productApi.list), []),
      safe(() => listAllRecords(warehouseApi.list, {}, 200), []),
      safe(() => listAllRecords(employeeApi.list, {}, 200), []),
      safe(() => listAllRecords(settleMethodApi.list, {}, 200), []),
      safe(() => dictDataApi.byCode('erp_unit'), []),
      safe(() => listAllRecords(productPriceApi.list), []),
      safe(() => commonRemarkApi.enabled(), []),
      safe(() => commonRemarkApi.enabled({ category: '行摘要' }), []),
      safe(() => getDeptList(), []),
    ])
    const partnerRows = (Array.isArray(p) ? p : []).filter(
      (x) => !x.partnerType || x.partnerType === 'SUPPLIER' || x.partnerType === 'BOTH',
    )
    setPartners(partnerRows)
    setProducts(Array.isArray(pr) ? pr : [])
    setWarehouses(Array.isArray(w) ? w : [])
    setEmployees(Array.isArray(e) ? e : [])
    setSettleMethods(Array.isArray(sm) ? sm : [])
    setUnits(Array.isArray(unitList) ? unitList : [])
    setProductPrices(Array.isArray(priceRows) ? priceRows : [])
    const allRemarks = Array.isArray(remarkList) ? remarkList : []
    setRemarks(allRemarks.filter((r) => r.category !== '行摘要'))
    setLineRemarks(Array.isArray(lineRemarkList) ? lineRemarkList : [])
    setDeptTree(Array.isArray(depts) ? depts : [])
  }

  const supplierOptions = useMemo(
    () => partners.map((p) => ({
      value: p.id,
      label: `${p.partnerName}${p.partnerCode ? ` (${p.partnerCode})` : ''}`,
    })),
    [partners],
  )

  const productCodeOptions = useMemo(
    () => products.map((p) => ({
      value: p.id,
      label: p.productCode || p.productName || String(p.id),
      search: `${p.productCode || ''} ${p.productName || ''}`,
    })),
    [products],
  )

  const productNameOptions = useMemo(
    () => products.map((p) => ({
      value: p.id,
      label: p.productCode ? `${p.productName}（${p.productCode}）` : p.productName,
      search: `${p.productName || ''} ${p.productCode || ''}`,
    })),
    [products],
  )

  const lineRemarkOptions = useMemo(
    () => lineRemarks.map((r) => ({ value: r.content, label: r.content })),
    [lineRemarks],
  )

  const unitOptions = useMemo(() => {
    const opts = units.map((u) => ({ value: u.value, label: u.label || u.value }))
    if (!opts.length) {
      return [
        { value: '件', label: '件' },
        { value: '盒', label: '盒' },
        { value: '瓶', label: '瓶' },
        { value: '箱', label: '箱' },
        { value: '坛', label: '坛' },
      ]
    }
    return opts
  }, [units])

  const filteredRemarks = useMemo(() => {
    const kw = (remarkFilter || '').trim()
    if (!kw) return remarks
    return remarks.filter((r) =>
      [r.content, r.remarkCode, r.queryCode, r.category].some((x) => String(x || '').includes(kw)))
  }, [remarks, remarkFilter])

  const resetNew = () => {
    skipWarehouseSync.current = true
    setEditingId(null)
    setStatus('DRAFT')
    setBillNo('')
    headerForm.resetFields()
    headerForm.setFieldsValue({
      billDate: dayjs(),
      status: 'DRAFT',
    })
    setLines(createEmptyLines())
  }

  useEffect(() => {
    loadMasters()
    resetNew()
    try {
      const saved = localStorage.getItem('erp.purBill.datePreset')
      if (saved) setDatePreset(saved)
    } catch {
      // ignore
    }
  }, [])

  useEffect(() => {
    if (skipWarehouseSync.current) {
      skipWarehouseSync.current = false
      return
    }
    if (readOnly || !headerWarehouseId) return
    const wh = warehouses.find((x) => x.id === headerWarehouseId)
    if (!wh) return
    setLines((prev) => prev.map((row) => (
      row.warehouseId ? row : { ...row, warehouseId: wh.id, warehouseName: wh.warehouseName }
    )))
  }, [headerWarehouseId, warehouses, readOnly])

  const totals = useMemo(() => {
    let qty = 0
    let amount = 0
    let tax = 0
    lines.forEach((line) => {
      if (!isFilledLine(line)) return
      const a = lineAmount(line.qty, line.price, line.amount)
      qty += Number(line.qty || 0)
      amount += a
      tax += Number(line.taxAmount || 0)
    })
    return { qty, amount, tax, totalWithTax: amount + tax }
  }, [lines])

  const updateLine = (index, patch) => {
    setLines((prev) => {
      const next = [...prev]
      const merged = { ...next[index], ...patch }
      if ('qty' in patch || 'price' in patch) {
        const q = Number(merged.qty || 0)
        const p = Number(merged.price || 0)
        merged.amount = Number((q * p).toFixed(2))
      }
      next[index] = merged
      return next
    })
  }

  const addLineAt = (index) => {
    setLines((prev) => {
      const next = [...prev]
      const wh = warehouses.find((x) => x.id === headerForm.getFieldValue('warehouseId'))
      next.splice(index + 1, 0, emptyLine(wh))
      return next
    })
  }

  const removeLineAt = (index) => {
    setLines((prev) => {
      if (prev.length <= 1) {
        const wh = warehouses.find((x) => x.id === headerForm.getFieldValue('warehouseId'))
        return [emptyLine(wh)]
      }
      return prev.filter((_, i) => i !== index)
    })
  }

  const onPickPartner = (id) => {
    const p = partners.find((x) => x.id === id)
    headerForm.setFieldsValue({
      partnerId: id,
      partnerName: p?.partnerName,
      settlePartnerId: id,
      settlePartnerName: p?.partnerName,
    })
  }

  const onPickWarehouse = (id) => {
    const w = warehouses.find((x) => x.id === id)
    headerForm.setFieldsValue({
      warehouseId: id,
      warehouseName: w?.warehouseName,
    })
  }

  const onPickProduct = (index, productId) => {
    if (!productId) {
      updateLine(index, {
        productId: undefined,
        productCode: '',
        productName: '',
      })
      return
    }
    const p = products.find((x) => x.id === productId)
    const wh = warehouses.find((x) => x.id === headerForm.getFieldValue('warehouseId'))
    const unit = p?.unit || lines[index]?.unit || '件'
    const lastPrice = pickPurchasePrice(productPrices, p?.productCode, unit)
    updateLine(index, {
      productId,
      productCode: p?.productCode || '',
      productName: p?.productName || '',
      unit,
      price: lastPrice ?? lines[index]?.price,
      warehouseId: lines[index]?.warehouseId || wh?.id,
      warehouseName: lines[index]?.warehouseName || wh?.warehouseName || '',
    })
  }

  const onChangeLineUnit = (index, nextUnit) => {
    const row = lines[index]
    const product = products.find((x) => x.id === row?.productId)
    const converted = convertLineUnit(product, row?.qty, row?.price, row?.unit, nextUnit || '')
    const priced = pickPurchasePrice(productPrices, product?.productCode, converted.unit)
    updateLine(index, {
      unit: converted.unit,
      qty: converted.qty,
      // 有该单位最近采购价则优先用价表；否则按换算保留金额
      price: priced != null ? priced : converted.price,
    })
  }

  const loadBill = async (id) => {
    const detail = await billsApi.detail(id)
    const wh = {
      id: detail.warehouseId,
      warehouseName: detail.warehouseName,
    }
    skipWarehouseSync.current = true
    setEditingId(detail.id)
    setStatus(detail.status || 'DRAFT')
    setBillNo(detail.billNo || '')
    headerForm.setFieldsValue({
      ...detail,
      billDate: detail.billDate ? dayjs(detail.billDate) : null,
      settlePartnerId: detail.partnerId,
      settlePartnerName: detail.partnerName,
      operatorName: detail.operatorCode || undefined,
      settleMethodCode: detail.settleMethodCode || undefined,
      settleMethodName: detail.settleMethodName || undefined,
      deptName: detail.deptName || undefined,
    })
    const productMap = Object.fromEntries(products.map((x) => [x.id, x]))
    const padded = padLines(detail.lines, wh).map((line) => ({
      ...line,
      productCode: line.productCode || productMap[line.productId]?.productCode || '',
    }))
    setLines(padded)
    setPickerOpen(false)
  }

  const buildPayload = async () => {
    const values = await headerForm.validateFields()
    const filled = lines.filter(isFilledLine).map((line, idx) => ({
      lineNo: idx + 1,
      productId: line.productId,
      productName: line.productName,
      unit: line.unit,
      qty: line.qty ?? 0,
      price: line.price ?? 0,
      amount: lineAmount(line.qty, line.price, line.amount),
      warehouseId: line.warehouseId || values.warehouseId,
      warehouseName: line.warehouseName || values.warehouseName,
      remark: line.remark,
    }))
    if (!filled.length) {
      message.warning('请至少录入一行明细')
      throw new Error('empty lines')
    }
    return {
      ...values,
      billType: BILL_TYPE,
      billNo: billNo || values.billNo,
      billDate: values.billDate ? values.billDate.format('YYYY-MM-DD') : undefined,
      partnerName: values.partnerName,
      warehouseName: values.warehouseName,
      operatorCode: values.operatorName || values.operatorCode,
      settleMethodCode: values.settleMethodCode,
      settleMethodName: values.settleMethodName,
      deptName: values.deptName,
      remark: values.remark,
      lines: filled,
    }
  }

  const applyRemark = () => {
    const row = remarks.find((x) => x.id === selectedRemarkId)
    if (!row) {
      message.warning('请选择摘要')
      return
    }
    headerForm.setFieldsValue({ remark: row.content })
    setRemarkOpen(false)
  }

  const onSave = async () => {
    setSaving(true)
    try {
      const payload = await buildPayload()
      if (editingId) {
        await billsApi.update(editingId, payload)
        message.success('保存成功')
        await loadBill(editingId)
      } else {
        const created = await billsApi.create(payload)
        message.success('新增成功')
        if (created?.id) {
          await loadBill(created.id)
        } else {
          resetNew()
        }
      }
    } catch (e) {
      if (e?.message !== 'empty lines') {
        // request interceptor / validate
      }
    } finally {
      setSaving(false)
    }
  }

  const onStatus = async (next) => {
    if (!editingId) {
      message.warning('请先保存单据')
      return
    }
    await billsApi.changeStatus(editingId, next)
    message.success('状态已更新')
    await loadBill(editingId)
  }

  const onDelete = async () => {
    if (!editingId) {
      resetNew()
      return
    }
    await billsApi.remove(editingId)
    message.success('已删除')
    resetNew()
  }

  const openPicker = () => {
    setPickerOpen(true)
    setQueryOpen(true)
  }

  const fetchPicker = async (params = pickerQuery, preset = datePreset, customRange) => {
    setPickerLoading(true)
    try {
      const [from, to] = resolveDateRange(preset, customRange)
      const values = queryForm.getFieldsValue()
      const res = await billsApi.list({
        ...params,
        billType: BILL_TYPE,
        billNo: values.billNo,
        partnerName: values.partnerName,
        dateFrom: from ? from.format('YYYY-MM-DD') : undefined,
        dateTo: to ? to.format('YYYY-MM-DD') : undefined,
      })
      setPickerRows(res?.records || [])
      setPickerTotal(res?.total || 0)
      setPickerQuery(params)
      setSelectedPickerId(null)
    } catch {
      setPickerRows([])
      setPickerTotal(0)
    } finally {
      setPickerLoading(false)
    }
  }

  const applyQuery = async () => {
    if (saveQueryTime) {
      try {
        localStorage.setItem('erp.purBill.datePreset', datePreset)
      } catch {
        // ignore
      }
    }
    const custom = queryForm.getFieldValue('customRange')
    setQueryOpen(false)
    await fetchPicker({ current: 1, size: pickerQuery.size }, datePreset, custom)
  }

  const cellBox = (node) => <div className={styles.cell}>{node}</div>
  const textCell = (text) => <div className={styles.readonlyCell}>{text ?? '-'}</div>

  const lineColumns = [
    {
      title: '行号',
      width: 52,
      align: 'center',
      fixed: 'left',
      render: (_, __, index) => <div className={styles.rowNo}>{index + 1}</div>,
    },
    {
      title: '操作',
      width: 64,
      align: 'center',
      fixed: 'left',
      render: (_, __, index) => (
        <div className={styles.rowOps}>
          {!readOnly && (
            <>
              <Button type="link" size="small" icon={<PlusCircleOutlined />} onClick={() => addLineAt(index)} />
              <Button type="link" size="small" danger icon={<MinusCircleOutlined />} onClick={() => removeLineAt(index)} />
            </>
          )}
        </div>
      ),
    },
    {
      title: '存货编号',
      dataIndex: 'productId',
      width: 130,
      render: (v, row, index) => (
        readOnly ? textCell(row.productCode) : cellBox(
          <Select
            variant="borderless"
            showSearch
            allowClear
            value={v}
            placeholder="选择编号"
            style={{ width: '100%' }}
            options={productCodeOptions}
            optionFilterProp="search"
            filterOption={(input, option) =>
              String(option?.search || option?.label || '').toLowerCase().includes(String(input).toLowerCase())}
            onChange={(id) => onPickProduct(index, id)}
          />,
        )
      ),
    },
    {
      title: '存货全名',
      dataIndex: 'productId',
      width: 200,
      render: (v, row, index) => (
        readOnly ? textCell(row.productName) : cellBox(
          <Select
            variant="borderless"
            showSearch
            allowClear
            value={v}
            placeholder="选择存货"
            style={{ width: '100%' }}
            options={productNameOptions}
            optionFilterProp="search"
            filterOption={(input, option) =>
              String(option?.search || option?.label || '').toLowerCase().includes(String(input).toLowerCase())}
            onChange={(id) => onPickProduct(index, id)}
          />,
        )
      ),
    },
    {
      title: '仓库全名',
      dataIndex: 'warehouseId',
      width: 140,
      render: (v, row, index) => (
        readOnly ? textCell(row.warehouseName) : cellBox(
          <Select
            variant="borderless"
            showSearch
            allowClear
            value={v}
            optionFilterProp="label"
            placeholder="仓库"
            style={{ width: '100%' }}
            options={warehouses.map((w) => ({ value: w.id, label: w.warehouseName }))}
            onChange={(id) => {
              const w = warehouses.find((x) => x.id === id)
              updateLine(index, { warehouseId: id, warehouseName: w?.warehouseName || '' })
            }}
          />,
        )
      ),
    },
    {
      title: '单位',
      dataIndex: 'unit',
      width: 88,
      render: (v, row, index) => {
        const product = products.find((x) => x.id === row.productId)
        const opts = productUnitOptions(product, unitOptions)
        return readOnly ? textCell(v) : cellBox(
          <Select
            variant="borderless"
            showSearch
            allowClear
            value={v || undefined}
            placeholder="单位"
            style={{ width: '100%' }}
            options={opts.length ? opts : unitOptions}
            optionFilterProp="label"
            onChange={(val) => onChangeLineUnit(index, val || '')}
          />,
        )
      },
    },
    {
      title: '数量',
      dataIndex: 'qty',
      width: 96,
      render: (v, _, index) => (
        readOnly ? textCell(v) : cellBox(
          <InputNumber
            variant="borderless"
            controls={false}
            value={v}
            style={{ width: '100%' }}
            onChange={(val) => updateLine(index, { qty: val })}
          />,
        )
      ),
    },
    {
      title: '单价',
      dataIndex: 'price',
      width: 96,
      render: (v, _, index) => (
        readOnly ? textCell(v) : cellBox(
          <InputNumber
            variant="borderless"
            controls={false}
            value={v}
            style={{ width: '100%' }}
            onChange={(val) => updateLine(index, { price: val })}
          />,
        )
      ),
    },
    {
      title: '金额',
      dataIndex: 'amount',
      width: 110,
      render: (v, row, index) => (
        readOnly ? textCell(v ?? lineAmount(row.qty, row.price, row.amount)) : cellBox(
          <InputNumber
            variant="borderless"
            controls={false}
            value={v}
            style={{ width: '100%' }}
            onChange={(val) => updateLine(index, { amount: val })}
          />,
        )
      ),
    },
    {
      title: '税额',
      dataIndex: 'taxAmount',
      width: 88,
      render: (v, _, index) => (
        readOnly ? textCell(v ?? 0) : cellBox(
          <InputNumber
            variant="borderless"
            controls={false}
            value={v}
            style={{ width: '100%' }}
            onChange={(val) => updateLine(index, { taxAmount: val })}
          />,
        )
      ),
    },
    {
      title: '价税合计',
      width: 110,
      render: (_, row) => {
        const a = lineAmount(row.qty, row.price, row.amount)
        return textCell(Number((a + Number(row.taxAmount || 0)).toFixed(2)))
      },
    },
    {
      title: '行摘要',
      dataIndex: 'remark',
      width: 160,
      render: (v, _, index) => (
        readOnly ? textCell(v) : cellBox(
          <Select
            variant="borderless"
            showSearch
            allowClear
            value={v || undefined}
            placeholder="行摘要"
            style={{ width: '100%' }}
            options={lineRemarkOptions}
            optionFilterProp="label"
            onChange={(val) => updateLine(index, { remark: val || '' })}
          />,
        )
      ),
    },
  ]

  const pickerColumns = [
    { title: '行号', width: 60, render: (_, __, i) => (pickerQuery.current - 1) * pickerQuery.size + i + 1 },
    { title: '日期', dataIndex: 'billDate', width: 110 },
    { title: '单据编号', dataIndex: 'billNo', width: 180 },
    { title: '单位全名', dataIndex: 'partnerName', ellipsis: true },
    { title: '金额', dataIndex: 'totalAmount', width: 100 },
    { title: '经手人全名', dataIndex: 'operatorCode', width: 120 },
    { title: '摘要', dataIndex: 'remark', ellipsis: true },
    {
      title: '状态',
      dataIndex: 'status',
      width: 80,
      render: (v) => {
        const meta = STATUS_MAP[v] || { label: v, color: 'default' }
        return <Tag color={meta.color}>{meta.label}</Tag>
      },
    },
  ]

  return (
    <div className={styles.page}>
      <div className={styles.toolbar}>
        <Space wrap>
          <Permission permission="erp:bill:add">
            <Button icon={<PlusOutlined />} onClick={resetNew}>新建</Button>
          </Permission>
          <Permission permission={editingId ? 'erp:bill:edit' : 'erp:bill:add'}>
            <Button type="primary" icon={<SaveOutlined />} loading={saving} disabled={readOnly} onClick={onSave}>
              保存
            </Button>
          </Permission>
          <Button icon={<FileSearchOutlined />} onClick={openPicker}>查询条件</Button>
          <Button
            icon={<ReloadOutlined />}
            onClick={async () => {
              await loadMasters()
              if (editingId) await loadBill(editingId)
              else resetNew()
            }}
          >
            刷新
          </Button>
          {editingId && status === 'DRAFT' && (
            <Permission permission="erp:bill:edit">
              <Button icon={<AuditOutlined />} onClick={() => onStatus('APPROVED')}>审核</Button>
            </Permission>
          )}
          {editingId && status === 'APPROVED' && (
            <Permission permission="erp:bill:edit">
              <Button icon={<CheckOutlined />} onClick={() => onStatus('POSTED')}>过账</Button>
            </Permission>
          )}
          <Permission permission="erp:bill:delete">
            <Popconfirm title="确认删除当前单据？" onConfirm={onDelete}>
              <Button danger icon={<DeleteOutlined />} disabled={readOnly && status === 'POSTED'}>删除</Button>
            </Popconfirm>
          </Permission>
        </Space>
        <div className={styles.meta}>
          <span>制单日期：<strong>{(watchedBillDate || dayjs()).format?.('YYYY-MM-DD') || dayjs().format('YYYY-MM-DD')}</strong></span>
          <span>单据编号：<strong>{billNo || '（保存后生成）'}</strong></span>
          <Tag color={(STATUS_MAP[status] || {}).color}>{STATUS_MAP[status]?.label || status}</Tag>
        </div>
      </div>

      <div className={styles.titleBar}>采购单</div>

      <div className={styles.headerPanel}>
        <Form form={headerForm} className={styles.headerForm} disabled={readOnly} layout="horizontal" labelCol={{ flex: '72px' }} wrapperCol={{ flex: 1 }} labelAlign="right">
          <Form.Item
            name="partnerId"
            label="供应商"
            rules={[{ required: true, message: '请选择供应商' }]}
          >
            <Select
              showSearch
              allowClear
              optionFilterProp="label"
              placeholder="选择供应商"
              options={supplierOptions}
              onChange={onPickPartner}
            />
          </Form.Item>
          <Form.Item name="partnerName" hidden noStyle><Input /></Form.Item>
          <Form.Item name="settlePartnerId" label="结算单位" rules={[{ required: true, message: '请选择结算单位' }]}>
            <Select
              showSearch
              allowClear
              optionFilterProp="label"
              placeholder="结算单位"
              options={supplierOptions}
              onChange={(id) => {
                const p = partners.find((x) => x.id === id)
                headerForm.setFieldsValue({ settlePartnerId: id, settlePartnerName: p?.partnerName })
              }}
            />
          </Form.Item>
          <Form.Item name="settlePartnerName" hidden noStyle><Input /></Form.Item>
          <Form.Item
            name="warehouseId"
            label="收货仓库"
            rules={[{ required: true, message: '请选择收货仓库' }]}
          >
            <Select
              showSearch
              allowClear
              optionFilterProp="label"
              placeholder="收货仓库"
              options={warehouses.map((w) => ({ value: w.id, label: w.warehouseName }))}
              onChange={onPickWarehouse}
            />
          </Form.Item>
          <Form.Item name="warehouseName" hidden noStyle><Input /></Form.Item>
          <Form.Item name="operatorName" label="经办人">
            <Select
              showSearch
              allowClear
              optionFilterProp="label"
              placeholder="经办人"
              options={employees.map((e) => ({
                value: e.empName,
                label: `${e.empName}${e.empCode ? ` (${e.empCode})` : ''}`,
              }))}
            />
          </Form.Item>
          <Form.Item name="settleMethodCode" label="结算方式">
            <Select
              showSearch
              allowClear
              optionFilterProp="label"
              placeholder="结算方式"
              options={settleMethods.map((m) => ({
                value: m.methodCode || m.methodName,
                label: m.methodName + (m.methodCode ? (" (" + m.methodCode + ")") : ""),
              }))}
              onChange={(code) => {
                const m = settleMethods.find((x) => (x.methodCode || x.methodName) === code)
                headerForm.setFieldsValue({
                  settleMethodCode: code,
                  settleMethodName: m?.methodName,
                })
              }}
            />
          </Form.Item>
          <Form.Item name="settleMethodName" hidden noStyle><Input /></Form.Item>
          <Form.Item name="deptName" label="部门">
            <TreeSelect
              allowClear
              showSearch
              treeDefaultExpandAll
              placeholder="选择部门"
              treeData={toDeptTreeData(deptTree)}
              treeNodeFilterProp="title"
            />
          </Form.Item>
          <Form.Item name="remark" label="摘要">
            <Input
              placeholder="摘要"
              allowClear
              addonAfter={(
                <Button
                  type="link"
                  size="small"
                  disabled={readOnly}
                  style={{ padding: 0 }}
                  onClick={() => {
                    setSelectedRemarkId(null)
                    setRemarkFilter('')
                    setRemarkOpen(true)
                  }}
                >
                  选用
                </Button>
              )}
            />
          </Form.Item>
          <Form.Item name="billDate" label="制单日期" rules={[{ required: true }]}>
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item label="应付金额">
            <InputNumber value={Number(totals.amount.toFixed(2))} disabled style={{ width: '100%' }} />
          </Form.Item>
        </Form>
      </div>

      <div className={styles.gridWrap}>
        <Table
          className={styles.grid}
          size="small"
          rowKey="_key"
          pagination={false}
          columns={lineColumns}
          dataSource={lines}
          scroll={{ x: 1360, y: 'calc(100vh - 420px)' }}
          bordered
          summary={() => (
            <Table.Summary fixed>
              <Table.Summary.Row className={styles.totalRow}>
                <Table.Summary.Cell index={0} colSpan={6}>合计</Table.Summary.Cell>
                <Table.Summary.Cell index={6}>{totals.qty}</Table.Summary.Cell>
                <Table.Summary.Cell index={7} />
                <Table.Summary.Cell index={8}>{totals.amount.toFixed(2)}</Table.Summary.Cell>
                <Table.Summary.Cell index={9}>{totals.tax.toFixed(2)}</Table.Summary.Cell>
                <Table.Summary.Cell index={10}>{totals.totalWithTax.toFixed(2)}</Table.Summary.Cell>
                <Table.Summary.Cell index={11} />
              </Table.Summary.Row>
            </Table.Summary>
          )}
        />
      </div>

      <div className={styles.footer}>
        <span>制单人：广东汾源酒业有限公司</span>
        <div className={styles.footerRight}>
          <span>数量合计：<strong>{totals.qty}</strong></span>
          <span>金额合计：<strong>{totals.amount.toFixed(2)}</strong></span>
          <span>价税合计：<strong>{totals.totalWithTax.toFixed(2)}</strong></span>
        </div>
      </div>

      <Modal
        title="单据选择：采购单"
        open={pickerOpen}
        onCancel={() => setPickerOpen(false)}
        width={960}
        destroyOnClose
        footer={[
          <Button key="query" icon={<SearchOutlined />} onClick={() => setQueryOpen(true)}>查询条件</Button>,
          <Button key="refresh" icon={<ReloadOutlined />} onClick={() => fetchPicker()}>刷新</Button>,
          <Button
            key="ok"
            type="primary"
            icon={<CheckOutlined />}
            disabled={!selectedPickerId}
            onClick={() => selectedPickerId && loadBill(selectedPickerId)}
          >
            选中
          </Button>,
          <Button key="close" onClick={() => setPickerOpen(false)}>关闭</Button>,
        ]}
      >
        <Table
          rowKey="id"
          size="small"
          loading={pickerLoading}
          columns={pickerColumns}
          dataSource={pickerRows}
          rowSelection={{
            type: 'radio',
            selectedRowKeys: selectedPickerId ? [selectedPickerId] : [],
            onChange: (keys) => setSelectedPickerId(keys[0]),
          }}
          onRow={(row) => ({
            onClick: () => setSelectedPickerId(row.id),
            onDoubleClick: () => loadBill(row.id),
          })}
          pagination={{
            current: pickerQuery.current,
            pageSize: pickerQuery.size,
            total: pickerTotal,
            onChange: (current, size) => fetchPicker({ current, size }),
          }}
        />
      </Modal>

      <Modal
        title="查询条件"
        open={queryOpen}
        onCancel={() => setQueryOpen(false)}
        onOk={applyQuery}
        okText="确定"
        destroyOnClose
        width={420}
      >
        <Form form={queryForm} layout="vertical">
          <Form.Item label="日期区间">
            <Select
              value={datePreset}
              options={DATE_PRESETS}
              onChange={setDatePreset}
              style={{ width: '100%' }}
            />
          </Form.Item>
          {datePreset === 'custom' && (
            <Form.Item name="customRange" label="自定义区间">
              <DatePicker.RangePicker style={{ width: '100%' }} />
            </Form.Item>
          )}
          <Form.Item name="billNo" label="单据编号">
            <Input allowClear placeholder="单据编号" />
          </Form.Item>
          <Form.Item name="partnerName" label="单位全名">
            <Input allowClear placeholder="供应商名称" />
          </Form.Item>
          <Checkbox checked={saveQueryTime} onChange={(e) => setSaveQueryTime(e.target.checked)}>
            保存查询时间
          </Checkbox>
        </Form>
      </Modal>

      <Modal
        title="常用摘要"
        open={remarkOpen}
        onCancel={() => setRemarkOpen(false)}
        width={720}
        destroyOnClose
        footer={[
          <Button key="ok" type="primary" disabled={!selectedRemarkId} onClick={applyRemark}>选中</Button>,
          <Button key="close" onClick={() => setRemarkOpen(false)}>关闭</Button>,
        ]}
      >
        <Input
          allowClear
          placeholder="按内容/编码/查询码筛选"
          style={{ marginBottom: 12 }}
          value={remarkFilter}
          onChange={(e) => setRemarkFilter(e.target.value)}
        />
        <Table
          rowKey="id"
          size="small"
          pagination={false}
          dataSource={filteredRemarks}
          columns={[
            { title: '编码', dataIndex: 'remarkCode', width: 90 },
            { title: '摘要内容', dataIndex: 'content', ellipsis: true },
            { title: '查询码', dataIndex: 'queryCode', width: 100 },
            { title: '类别', dataIndex: 'category', width: 110 },
          ]}
          rowSelection={{
            type: 'radio',
            selectedRowKeys: selectedRemarkId ? [selectedRemarkId] : [],
            onChange: (keys) => setSelectedRemarkId(keys[0]),
          }}
          onRow={(row) => ({
            onClick: () => setSelectedRemarkId(row.id),
            onDoubleClick: () => {
              setSelectedRemarkId(row.id)
              headerForm.setFieldsValue({ remark: row.content })
              setRemarkOpen(false)
            },
          })}
        />
      </Modal>
    </div>
  )
}
