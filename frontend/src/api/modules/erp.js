import request from '@/utils/request'

function createCrudApi(basePath) {
  return {
    list: (params) => request.get(basePath, { params }),
    detail: (id) => request.get(`${basePath}/${id}`),
    create: (data) => request.post(basePath, data),
    update: (id, data) => request.put(`${basePath}/${id}`, data),
    remove: (ids) => request.delete(`${basePath}/${ids}`),
  }
}

/** 单据下拉：翻页拉全量主数据，避免默认 size=10 / 单页截断导致「少字典」 */
export async function listAllRecords(listFn, params = {}, pageSize = 500) {
  const size = Math.max(50, Number(pageSize) || 500)
  const all = []
  let current = 1
  let total = Infinity
  while (all.length < total && current <= 50) {
    const res = await listFn({ ...params, current, size })
    const rows = res?.records || []
    total = Number(res?.total ?? rows.length)
    all.push(...rows)
    if (!rows.length || rows.length < size) break
    current += 1
  }
  return all
}

export const partnerApi = createCrudApi('/erp/partners')
export const productApi = createCrudApi('/erp/products')
export const warehouseApi = createCrudApi('/erp/warehouses')
export const settleMethodApi = createCrudApi('/erp/settle-methods')
export const productPriceApi = createCrudApi('/erp/product-prices')
export const arapApi = createCrudApi('/erp/arap-bills')
export const projectApi = createCrudApi('/erp/projects')
export const employeeApi = createCrudApi('/erp/employees')
export const assetApi = createCrudApi('/erp/assets')
export const commonRemarkApi = {
  ...createCrudApi('/erp/common-remarks'),
  enabled: (params) => request.get('/erp/common-remarks/enabled', { params }),
  categories: () => request.get('/erp/common-remarks/categories'),
}

export const billsApi = {
  ...createCrudApi('/erp/bills'),
  changeStatus: (id, status) => request.put(`/erp/bills/${id}/status`, null, { params: { status } }),
  batchStatus: (ids, status) => request.put('/erp/bills/batch-status', null, { params: { ids, status } }),
  pushDown: (id, targetBillType) =>
    request.post(`/erp/bills/${id}/push-down`, null, { params: { targetBillType } }),
  relations: (id) => request.get(`/erp/bills/${id}/relations`),
}

export const stockApi = {
  balances: (params) => request.get('/erp/stock/balances', { params }),
  ledgers: (params) => request.get('/erp/stock/ledgers', { params }),
  rebuild: () => request.post('/erp/stock/rebuild'),
}

export const accountContextApi = {
  get: () => request.get('/erp/account-context'),
}

export const reconcileApi = {
  overview: () => request.get('/erp/reconcile'),
  bills: (params) => request.get('/erp/reconcile/bills', { params }),
  exportBills: (params) =>
    request.get('/erp/reconcile/bills/export', {
      params,
      responseType: 'blob',
    }),
}

/** 路由 path → 单据类型 */
export const BILL_TYPE_BY_PATH = {
  '/purchase/req': 'PUR_REQ',
  '/purchase/order': 'PUR_ORDER',
  '/purchase/est-in': 'PUR_EST_IN',
  '/purchase/bill': 'PUR_BILL',
  '/purchase/return': 'PUR_RETURN',
  '/purchase/invoice': 'PUR_INVOICE',
  '/purchase/trade-fee': 'TRADE_FEE',
  '/purchase/fee-alloc': 'PUR_FEE_ALLOC',
  '/sales/order': 'SALE_ORDER',
  '/sales/bill': 'SALE_BILL',
  '/sales/return': 'SALE_RETURN',
  '/stock/in': 'STOCK_IN',
  '/stock/out': 'STOCK_OUT',
  '/stock/check': 'STOCK_CHECK',
  '/stock/transfer': 'STOCK_TRANSFER',
  '/stock/gain': 'STOCK_GAIN',
  '/stock/loss': 'STOCK_LOSS',
}

export const BILL_LABELS = {
  PUR_REQ: '请购单',
  PUR_ORDER: '采购订单',
  PUR_EST_IN: '估价入库单',
  PUR_BILL: '采购单',
  PUR_RETURN: '采购退货单',
  PUR_INVOICE: '采购开票',
  TRADE_FEE: '购销费用单',
  PUR_FEE_ALLOC: '采购费用分配单',
  SALE_ORDER: '销售订单',
  SALE_BILL: '销售单',
  SALE_RETURN: '销售退货单',
  STOCK_IN: '其它入库单',
  STOCK_OUT: '其它出库单',
  STOCK_CHECK: '盘点单',
  STOCK_TRANSFER: '调拨单',
  STOCK_GAIN: '报溢单',
  STOCK_LOSS: '报损单',
}

export const ARAP_TYPE_BY_PATH = {
  '/arap/receivable': 'AR_RECEIVABLE',
  '/arap/payable': 'AP_PAYABLE',
  '/arap/receipt': 'AR_RECEIPT',
  '/arap/payment': 'AP_PAYMENT',
}

export const ARAP_LABELS = {
  AR_RECEIVABLE: '应收款',
  AP_PAYABLE: '应付款',
  AR_RECEIPT: '收款单',
  AP_PAYMENT: '付款单',
}
