/**
 * H5 全量业务路由：与 PC src/router 对齐
 * 列表 path（相对 /h5）→ h5Element + 可选 form/detail
 */
import { createH5CrudRoute } from '@/h5/utils/createCrudRoute'
import { billRoute } from '@/h5/pages/bill'
import { arapRoute } from '@/h5/pages/arap'
import { workbenchRoute } from '@/h5/pages/Workbench'
import H5BizPlaceholder from '@/h5/pages/Placeholder'
import H5StockBalancePage from '@/h5/pages/special/StockBalance'
import H5AccountContextPage from '@/h5/pages/special/AccountContext'
import H5ReconcilePage from '@/h5/pages/special/Reconcile'
import H5RelationsPage from '@/h5/pages/special/Relations'
import H5LedgerPage from '@/h5/pages/special/Ledger'
import H5CmCloudSyncPage from '@/h5/pages/special/CmCloudSync'
import H5DashboardPage from '@/h5/pages/special/Dashboard'
import H5SettingsPage from '@/h5/pages/special/Settings'
import H5BankVoucherPage from '@/h5/pages/special/BankVoucher'
import H5LogsPage from '@/h5/pages/special/Logs'
import {
  partnerApi, productApi, warehouseApi, projectApi, employeeApi, assetApi, commonRemarkApi,
} from '@/api/modules/erp'
import {
  onlineSaleApi, salesRankApi, inventoryApi, productStructureApi, customerDevApi,
  customerMaintainApi, priceCompareApi, offsiteSaleApi, receivableApi, kingdeeVoucherApi,
} from '@/api/modules/business'
import { kingdeeCredentialApi, kingdeeAccountSetApi } from '@/api/modules/kingdee'
import {
  h5UserApi, h5RoleApi, h5DeptApi, h5MenuApi, h5ConfigApi,
} from '@/h5/pages/system/apis'
import { dictTypeApi } from '@/api/modules/dict'

const headerRemarkApi = {
  list: (params) => commonRemarkApi.list({
    ...params,
    excludeCategory: params?.category ? undefined : '行摘要',
  }),
  detail: (id) => commonRemarkApi.detail(id),
  create: (data) => commonRemarkApi.create({ ...data, category: data.category || '常用批示语' }),
  update: (id, data) => commonRemarkApi.update(id, data),
  remove: (ids) => commonRemarkApi.remove(ids),
}

const lineRemarkApi = {
  list: (params) => commonRemarkApi.list({ ...params, category: '行摘要' }),
  detail: (id) => commonRemarkApi.detail(id),
  create: (data) => commonRemarkApi.create({ ...data, category: '行摘要' }),
  update: (id, data) => commonRemarkApi.update(id, { ...data, category: '行摘要' }),
  remove: (ids) => commonRemarkApi.remove(ids),
}

const h5DictTypeApi = {
  list: dictTypeApi.list,
  detail: async (id) => {
    const res = await dictTypeApi.list({ current: 1, size: 200 })
    const list = res?.records || res?.list || []
    return list.find((x) => String(x.id) === String(id))
  },
  create: dictTypeApi.create,
  update: dictTypeApi.update,
  remove: dictTypeApi.remove,
}

/** 已接入 H5 的全部业务 */
export const H5_ADMIN_ROUTES = [
  // —— 首页 / 设置 ——
  { path: 'dashboard', title: '经营概览', h5Element: <H5DashboardPage /> },
  { path: 'sub-dashboard', title: '子大屏', h5Element: <H5DashboardPage /> },
  { path: 'settings', title: '设置', h5Element: <H5SettingsPage /> },
  createH5CrudRoute({
    path: 'settings/config',
    title: '参数配置',
    api: h5ConfigApi,
    fields: [
      { name: 'configName', label: '名称', type: 'text', primary: true },
      { name: 'configKey', label: '键名', type: 'text', search: true },
      { name: 'configValue', label: '键值', type: 'text', required: true },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
    primaryField: 'configName',
  }),

  // —— 系统 ——
  createH5CrudRoute({
    path: 'system/user',
    title: '用户管理',
    api: h5UserApi,
    permissions: { add: 'system:user:add', edit: 'system:user:edit', delete: 'system:user:delete' },
    primaryField: 'username',
    fields: [
      { name: 'username', label: '用户名', type: 'text', required: true, search: true, primary: true },
      { name: 'nickname', label: '昵称', type: 'text' },
      { name: 'phone', label: '手机', type: 'text' },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        tagColorMap: { 1: 'green', 0: 'default' },
        options: [
          { label: '正常', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
      { name: 'password', label: '密码', type: 'text', card: false, detail: false },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'system/role',
    title: '角色管理',
    api: h5RoleApi,
    permissions: { add: 'system:role:add', edit: 'system:role:edit', delete: 'system:role:delete' },
    primaryField: 'roleName',
    fields: [
      { name: 'roleName', label: '角色名', type: 'text', required: true, search: true, primary: true },
      { name: 'roleKey', label: '权限字符', type: 'text' },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '正常', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'system/dept',
    title: '部门管理',
    api: h5DeptApi,
    permissions: { add: 'system:dept:add', edit: 'system:dept:edit', delete: 'system:dept:delete' },
    primaryField: 'name',
    fields: [
      { name: 'name', label: '部门名称', type: 'text', required: true, search: true, primary: true },
      { name: 'code', label: '编码', type: 'text' },
      { name: 'sort', label: '排序', type: 'number', precision: 0 },
      { name: 'leader', label: '负责人', type: 'text' },
      { name: 'phone', label: '电话', type: 'text' },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '正常', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
    ],
  }),
  createH5CrudRoute({
    path: 'system/menu',
    title: '菜单管理',
    api: h5MenuApi,
    permissions: { add: 'system:menu:add', edit: 'system:menu:edit', delete: 'system:menu:delete' },
    primaryField: 'name',
    fields: [
      { name: 'name', label: '菜单名称', type: 'text', required: true, search: true, primary: true },
      { name: 'path', label: '路由', type: 'text' },
      { name: 'icon', label: '图标', type: 'text', card: false },
      {
        name: 'type',
        label: '类型',
        type: 'select',
        tag: true,
        options: [
          { label: '目录', value: 0 },
          { label: '菜单', value: 1 },
          { label: '按钮', value: 2 },
        ],
      },
      { name: 'permission', label: '权限标识', type: 'text', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'system/dict',
    title: '字典管理',
    api: h5DictTypeApi,
    permissions: { add: 'system:dict:add', edit: 'system:dict:edit', delete: 'system:dict:delete' },
    primaryField: 'dictName',
    fields: [
      { name: 'dictName', label: '字典名称', type: 'text', required: true, search: true, primary: true },
      { name: 'dictType', label: '字典类型', type: 'text', required: true },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '正常', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'system/config',
    title: '参数配置',
    api: h5ConfigApi,
    fields: [
      { name: 'configName', label: '名称', type: 'text', primary: true },
      { name: 'configKey', label: '键名', type: 'text', search: true },
      { name: 'configValue', label: '键值', type: 'text', required: true },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),

  // —— 日志 ——
  { path: 'log/oper', title: '操作日志', h5Element: <H5LogsPage /> },
  { path: 'log/login', title: '登录日志', h5Element: <H5LogsPage /> },

  // —— 经营业务 ——
  createH5CrudRoute({
    path: 'business/online-sale',
    title: '在线销售',
    api: onlineSaleApi,
    permissions: { add: 'business:onlineSale:add', edit: 'business:onlineSale:edit', delete: 'business:onlineSale:delete' },
    primaryField: 'channelName',
    fields: [
      {
        name: 'channelName',
        label: 'ERP客户',
        type: 'select',
        required: true,
        search: true,
        primary: true,
        options: [
          { label: '美福', value: '美福' },
          { label: '美团名酒行', value: '美团名酒行' },
        ],
      },
      { name: 'periodName', label: '期间', type: 'text', search: true },
      { name: 'saleAmount', label: '销售额', type: 'number', required: true },
      { name: 'shipAmount', label: '发货额', type: 'number' },
      { name: 'paymentAmount', label: '回款额', type: 'number' },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/sales-rank',
    title: '销售排名',
    api: salesRankApi,
    permissions: { add: 'business:salesRank:add', edit: 'business:salesRank:edit', delete: 'business:salesRank:delete' },
    primaryField: 'companyName',
    fields: [
      { name: 'companyName', label: '公司', type: 'text', required: true, search: true, primary: true },
      { name: 'amount', label: '金额', type: 'number', required: true },
      { name: 'salesRatio', label: '销售占比(%)', type: 'number', required: true },
      {
        name: 'trend',
        label: '升降',
        type: 'select',
        tag: true,
        options: [
          { label: '上升', value: 1 },
          { label: '持平', value: 0 },
          { label: '下降', value: -1 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/inventory',
    title: '汾源酒库存',
    api: inventoryApi,
    permissions: { add: 'business:inventory:add', edit: 'business:inventory:edit', delete: 'business:inventory:delete' },
    primaryField: 'productName',
    fields: [
      { name: 'productName', label: '品名', type: 'text', required: true, search: true, primary: true },
      { name: 'spec', label: '规格', type: 'text' },
      { name: 'quantity', label: '数量', type: 'number', required: true },
      { name: 'amount', label: '金额', type: 'number', required: true },
      {
        name: 'warehouse',
        label: '分库',
        type: 'select',
        search: true,
        options: [
          { label: '全部仓库汇总', value: '全部仓库汇总' },
          { label: '门店前厅+后库', value: '门店前厅+后库' },
          { label: '门店前厅', value: '门店前厅' },
          { label: '后库', value: '后库' },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/product-structure',
    title: '销售产品结构',
    api: productStructureApi,
    permissions: { add: 'business:productStructure:add', edit: 'business:productStructure:edit', delete: 'business:productStructure:delete' },
    primaryField: 'productName',
    fields: [
      {
        name: 'series',
        label: '系列',
        type: 'select',
        required: true,
        search: true,
        options: [
          { label: '汾酒系列', value: '汾酒系列' },
          { label: '茅台系列', value: '茅台系列' },
        ],
      },
      { name: 'productName', label: '产品', type: 'text', required: true, search: true, primary: true },
      { name: 'quantity', label: '销量(箱)', type: 'number', required: true },
      { name: 'ratio', label: '占比(%)', type: 'number' },
    ],
  }),
  createH5CrudRoute({
    path: 'business/customer-dev',
    title: '客户开发',
    api: customerDevApi,
    permissions: { add: 'business:customerDev:add', edit: 'business:customerDev:edit', delete: 'business:customerDev:delete' },
    primaryField: 'name',
    fields: [
      { name: 'name', label: '客户名称', type: 'text', required: true, search: true, primary: true },
      { name: 'openMonth', label: '新开月份', type: 'text', required: true },
      { name: 'amount', label: '当月销售额', type: 'number' },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/customer-maintain',
    title: '客户维护监管',
    api: customerMaintainApi,
    permissions: { add: 'business:customerMaintain:add', edit: 'business:customerMaintain:edit', delete: 'business:customerMaintain:delete' },
    primaryField: 'customerName',
    fields: [
      { name: 'customerName', label: '客户名称', type: 'text', required: true, search: true, primary: true },
      { name: 'contactPhone', label: '联系电话', type: 'text' },
      { name: 'lastPurchaseDate', label: '最近购买日', type: 'text' },
      { name: 'daysSincePurchase', label: '未复购天数', type: 'number' },
      {
        name: 'alertStatus',
        label: '预警',
        type: 'select',
        tag: true,
        tagColorMap: { 0: 'green', 1: 'red' },
        options: [
          { label: '正常', value: 0 },
          { label: '60天未复购', value: 1 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/price-compare',
    title: '酒类价格对比',
    api: priceCompareApi,
    permissions: { add: 'business:priceCompare:add', edit: 'business:priceCompare:edit', delete: 'business:priceCompare:delete' },
    primaryField: 'productName',
    fields: [
      { name: 'productName', label: '产品名称', type: 'text', required: true, search: true, primary: true },
      { name: 'spec', label: '规格', type: 'text' },
      { name: 'salePrice', label: '汾源销售价', type: 'number', required: true },
      { name: 'jdPrice', label: '京东官方店', type: 'number' },
      { name: 'tmallPrice', label: '天猫官方店', type: 'number' },
      { name: 'crawlTime', label: '抓取时间', type: 'text', card: false },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'business/offsite-sales',
    title: '异地销售统计',
    api: offsiteSaleApi,
    permissions: { add: 'business:offsiteSales:add', edit: 'business:offsiteSales:edit', delete: 'business:offsiteSales:delete' },
    primaryField: 'productName',
    fields: [
      { name: 'productName', label: '产品名称', type: 'text', required: true, search: true, primary: true },
      { name: 'quantity', label: '销量', type: 'number', required: true },
      { name: 'province', label: '省份', type: 'text', required: true, search: true },
      { name: 'city', label: '城市', type: 'text' },
      {
        name: 'sourceType',
        label: '来源',
        type: 'select',
        tag: true,
        options: [
          { label: 'ERP', value: 'ERP' },
          { label: '京东物流', value: 'JD' },
        ],
      },
      { name: 'orderNo', label: '单据号', type: 'text', card: false },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  { path: 'business/cmcloud-sync', title: '管家婆同步', h5Element: <H5CmCloudSyncPage /> },

  // —— 财务 / 金蝶 ——
  createH5CrudRoute({
    path: 'finance/receivable',
    title: '应收账款',
    api: receivableApi,
    permissions: { add: 'finance:receivable:add', edit: 'finance:receivable:edit', delete: 'finance:receivable:delete' },
    primaryField: 'name',
    fields: [
      { name: 'name', label: '名称', type: 'text', required: true, search: true, primary: true },
      { name: 'amount', label: '金额', type: 'number', required: true },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'finance/kingdee-voucher',
    title: '凭证记录',
    api: kingdeeVoucherApi,
    permissions: { add: 'finance:kingdeeVoucher:add', edit: 'finance:kingdeeVoucher:edit', delete: 'finance:kingdeeVoucher:delete' },
    primaryField: 'bankFlowNo',
    fields: [
      { name: 'bankFlowNo', label: '银行流水号', type: 'text', required: true, search: true, primary: true },
      { name: 'counterparty', label: '对方户名', type: 'text', search: true },
      { name: 'amount', label: '金额', type: 'number', required: true },
      { name: 'flowDate', label: '流水日期', type: 'text' },
      {
        name: 'syncStatus',
        label: '同步状态',
        type: 'select',
        tag: true,
        tagColorMap: { 0: 'processing', 1: 'green', 2: 'red' },
        options: [
          { label: '待同步', value: 0 },
          { label: '已写入金蝶', value: 1 },
          { label: '同步失败', value: 2 },
        ],
      },
    ],
  }),
  createH5CrudRoute({
    path: 'kingdee/credential',
    title: '金蝶账号密码',
    api: kingdeeCredentialApi,
    permissions: { add: 'kingdee:credential:add', edit: 'kingdee:credential:edit', delete: 'kingdee:credential:delete' },
    primaryField: 'name',
    fields: [
      { name: 'name', label: '名称', type: 'text', required: true, search: true, primary: true },
      { name: 'username', label: '账号', type: 'text', required: true },
      { name: 'password', label: '密码', type: 'text', card: false, detail: false },
      { name: 'kingdeeUrl', label: '地址', type: 'text', card: false },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '启用', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
    ],
  }),
  createH5CrudRoute({
    path: 'kingdee/account-set',
    title: '金蝶账套',
    api: kingdeeAccountSetApi,
    permissions: { add: 'kingdee:accountSet:add', edit: 'kingdee:accountSet:edit', delete: 'kingdee:accountSet:delete' },
    primaryField: 'accountName',
    fields: [
      { name: 'accountName', label: '账套名称', type: 'text', required: true, search: true, primary: true },
      { name: 'dbId', label: '账套ID', type: 'text' },
      { name: 'credentialId', label: '凭据ID', type: 'number', card: false },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '启用', value: 1 },
          { label: '停用', value: 0 },
        ],
      },
    ],
  }),
  { path: 'kingdee/bank-voucher', title: '银行流水凭证', h5Element: <H5BankVoucherPage /> },

  // —— 基础档案 ——
  createH5CrudRoute({
    path: 'base/partner',
    title: '客商档案',
    api: partnerApi,
    permissions: { add: 'erp:partner:add', edit: 'erp:partner:edit', delete: 'erp:partner:delete' },
    primaryField: 'partnerName',
    fields: [
      { name: 'partnerCode', label: '编码', type: 'text' },
      { name: 'partnerName', label: '名称', type: 'text', required: true, search: true, primary: true },
      {
        name: 'partnerType',
        label: '类型',
        type: 'select',
        tag: true,
        tagColorMap: { CUSTOMER: 'blue', SUPPLIER: 'green', BOTH: 'purple' },
        options: [
          { label: '客户', value: 'CUSTOMER' },
          { label: '供应商', value: 'SUPPLIER' },
          { label: '两者', value: 'BOTH' },
        ],
      },
      { name: 'contactName', label: '联系人', type: 'text' },
      { name: 'phone', label: '电话', type: 'text' },
      { name: 'province', label: '省份', type: 'text' },
      { name: 'address', label: '地址', type: 'text', card: false },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'base/product',
    title: '存货档案',
    api: productApi,
    permissions: { add: 'erp:product:add', edit: 'erp:product:edit', delete: 'erp:product:delete' },
    primaryField: 'productName',
    fields: [
      { name: 'productCode', label: '编码', type: 'text' },
      { name: 'productName', label: '名称', type: 'text', required: true, search: true, primary: true },
      { name: 'spec', label: '规格', type: 'text' },
      { name: 'unit', label: '单位', type: 'text' },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'base/warehouse',
    title: '仓库档案',
    api: warehouseApi,
    permissions: { add: 'erp:warehouse:add', edit: 'erp:warehouse:edit', delete: 'erp:warehouse:delete' },
    primaryField: 'warehouseName',
    fields: [
      { name: 'warehouseCode', label: '编码', type: 'text' },
      { name: 'warehouseName', label: '名称', type: 'text', required: true, search: true, primary: true },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'base/remark',
    title: '常用摘要',
    api: headerRemarkApi,
    permissions: { add: 'erp:remark:add', edit: 'erp:remark:edit', delete: 'erp:remark:delete' },
    primaryField: 'content',
    fields: [
      { name: 'remarkCode', label: '编码', type: 'text' },
      { name: 'content', label: '摘要内容', type: 'text', required: true, search: true, primary: true },
      { name: 'queryCode', label: '查询码', type: 'text' },
      {
        name: 'category',
        label: '摘要类别',
        type: 'select',
        search: true,
        options: [
          { label: '常用批示语', value: '常用批示语' },
          { label: '凭证摘要', value: '凭证摘要' },
        ],
      },
      { name: 'sort', label: '排序', type: 'number', precision: 0, card: false },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '启用', value: 1 },
          { label: '禁用', value: 0 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  createH5CrudRoute({
    path: 'base/line-remark',
    title: '行摘要',
    api: lineRemarkApi,
    permissions: { add: 'erp:remark:add', edit: 'erp:remark:edit', delete: 'erp:remark:delete' },
    primaryField: 'content',
    fields: [
      { name: 'remarkCode', label: '编码', type: 'text' },
      { name: 'content', label: '行摘要内容', type: 'text', required: true, search: true, primary: true },
      { name: 'queryCode', label: '查询码', type: 'text' },
      { name: 'sort', label: '排序', type: 'number', precision: 0, card: false },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '启用', value: 1 },
          { label: '禁用', value: 0 },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  { path: 'base/account-context', title: '账套上下文', h5Element: <H5AccountContextPage /> },
  { path: 'base/reconcile', title: '同步对账', h5Element: <H5ReconcilePage /> },
  { path: 'base/relations', title: '表关联流程', h5Element: <H5RelationsPage /> },

  // —— 采购 ——
  workbenchRoute('purchase/workbench', '采购工作台', [
    { path: '/purchase/req', label: '请购单' },
    { path: '/purchase/order', label: '采购订单' },
    { path: '/purchase/est-in', label: '估价入库单' },
    { path: '/purchase/bill', label: '采购单' },
    { path: '/purchase/return', label: '采购退货单' },
    { path: '/purchase/invoice', label: '采购开票' },
    { path: '/purchase/trade-fee', label: '购销费用单' },
    { path: '/purchase/fee-alloc', label: '采购费用分配单' },
  ], '对应管家婆采购模块'),
  billRoute('purchase/req', '请购单'),
  billRoute('purchase/order', '采购订单'),
  billRoute('purchase/est-in', '估价入库单'),
  billRoute('purchase/bill', '采购单'),
  billRoute('purchase/return', '采购退货单'),
  billRoute('purchase/invoice', '采购开票'),
  billRoute('purchase/trade-fee', '购销费用单'),
  billRoute('purchase/fee-alloc', '采购费用分配单'),

  // —— 销售 ——
  workbenchRoute('sales/workbench', '销售工作台', [
    { path: '/sales/order', label: '销售订单' },
    { path: '/sales/bill', label: '销售单' },
    { path: '/sales/return', label: '销售退货单' },
  ]),
  billRoute('sales/order', '销售订单'),
  billRoute('sales/bill', '销售单'),
  billRoute('sales/return', '销售退货单'),

  // —— 库存 ——
  workbenchRoute('stock/workbench', '库存工作台', [
    { path: '/stock/in', label: '其它入库单' },
    { path: '/stock/out', label: '其它出库单' },
    { path: '/stock/transfer', label: '调拨单' },
    { path: '/stock/gain', label: '报溢单' },
    { path: '/stock/loss', label: '报损单' },
    { path: '/stock/check', label: '盘点单' },
    { path: '/stock/balance', label: 'ERP库存余额' },
  ]),
  billRoute('stock/in', '其它入库单'),
  billRoute('stock/out', '其它出库单'),
  billRoute('stock/transfer', '调拨单'),
  billRoute('stock/gain', '报溢单'),
  billRoute('stock/loss', '报损单'),
  billRoute('stock/check', '盘点单'),
  { path: 'stock/balance', title: 'ERP库存余额', h5Element: <H5StockBalancePage /> },

  // —— 往来 ——
  workbenchRoute('arap/workbench', '往来工作台', [
    { path: '/arap/receivable', label: '应收款' },
    { path: '/arap/payable', label: '应付款' },
    { path: '/arap/receipt', label: '收款单' },
    { path: '/arap/payment', label: '付款单' },
  ]),
  arapRoute('arap/receivable', '应收款'),
  arapRoute('arap/payable', '应付款'),
  arapRoute('arap/receipt', '收款单'),
  arapRoute('arap/payment', '付款单'),

  // —— P2/P3 工作台 & 档案 ——
  workbenchRoute('wms/workbench', '仓配工作台', [
    { path: '/stock/balance', label: '库存余额' },
    { path: '/stock/transfer', label: '调拨单' },
  ], '仓配管理（分期扩展）'),
  workbenchRoute('marketing/workbench', '营销工作台', [
    { path: '/business/sales-rank', label: '销售排名' },
    { path: '/business/price-compare', label: '价格对比' },
  ]),
  workbenchRoute('expense/workbench', '费用工作台', [
    { path: '/purchase/trade-fee', label: '购销费用单' },
    { path: '/arap/payment', label: '付款单' },
  ]),
  workbenchRoute('project/workbench', '项目工作台', [
    { path: '/project/list', label: '项目档案' },
  ]),
  createH5CrudRoute({
    path: 'project/list',
    title: '项目档案',
    api: projectApi,
    permissions: { add: 'erp:project:add', edit: 'erp:project:edit', delete: 'erp:project:delete' },
    primaryField: 'projectName',
    fields: [
      { name: 'projectCode', label: '编码', type: 'text' },
      { name: 'projectName', label: '项目名称', type: 'text', required: true, search: true, primary: true },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        search: true,
        options: [
          { label: '进行中', value: 'OPEN' },
          { label: '已完成', value: 'DONE' },
          { label: '作废', value: 'VOID' },
        ],
      },
      { name: 'ownerName', label: '负责人', type: 'text' },
      { name: 'partnerName', label: '往来单位', type: 'text' },
      { name: 'startDate', label: '开始日期', type: 'text' },
      { name: 'budgetAmount', label: '预算', type: 'number' },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  workbenchRoute('hr/workbench', '人事工作台', [
    { path: '/hr/list', label: '员工档案' },
  ]),
  createH5CrudRoute({
    path: 'hr/list',
    title: '员工档案',
    api: employeeApi,
    permissions: { add: 'erp:hr:add', edit: 'erp:hr:edit', delete: 'erp:hr:delete' },
    primaryField: 'empName',
    fields: [
      { name: 'empCode', label: '工号', type: 'text' },
      { name: 'empName', label: '姓名', type: 'text', required: true, search: true, primary: true },
      { name: 'deptName', label: '部门', type: 'text' },
      { name: 'titleName', label: '岗位', type: 'text' },
      { name: 'phone', label: '电话', type: 'text' },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        search: true,
        options: [
          { label: '在职', value: 'ACTIVE' },
          { label: '离职', value: 'LEAVE' },
        ],
      },
      { name: 'hireDate', label: '入职日期', type: 'text' },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  workbenchRoute('asset/workbench', '资产工作台', [
    { path: '/asset/list', label: '资产档案' },
  ]),
  createH5CrudRoute({
    path: 'asset/list',
    title: '资产档案',
    api: assetApi,
    permissions: { add: 'erp:asset:add', edit: 'erp:asset:edit', delete: 'erp:asset:delete' },
    primaryField: 'assetName',
    fields: [
      { name: 'assetCode', label: '编码', type: 'text' },
      { name: 'assetName', label: '资产名称', type: 'text', required: true, search: true, primary: true },
      { name: 'category', label: '类别', type: 'text' },
      { name: 'warehouseName', label: '存放位置', type: 'text' },
      { name: 'qty', label: '数量', type: 'number' },
      { name: 'originalValue', label: '原值', type: 'number' },
      {
        name: 'status',
        label: '状态',
        type: 'select',
        tag: true,
        options: [
          { label: '在用', value: 'IN_USE' },
          { label: '闲置', value: 'IDLE' },
          { label: '报废', value: 'SCRAP' },
        ],
      },
      { name: 'remark', label: '备注', type: 'textarea', card: false },
    ],
  }),
  { path: 'ledger/kingdee', title: '总账走金蝶', h5Element: <H5LedgerPage /> },
  { path: 'cashier/kingdee', title: '出纳走金蝶', h5Element: <H5LedgerPage /> },
]

/** 展开为 react-router children（挂在 /h5 下） */
export function buildH5BizRouteChildren() {
  const children = []

  H5_ADMIN_ROUTES.forEach((r) => {
    children.push({
      path: r.path,
      element: r.h5Element,
      handle: { title: r.title, showBack: true },
    })
    if (r.formElement) {
      children.push({
        path: `${r.path}/form`,
        element: r.formElement,
        handle: { title: `新增${r.title}`, showBack: true },
      })
      children.push({
        path: `${r.path}/form/:id`,
        element: r.formElement,
        handle: { title: `编辑${r.title}`, showBack: true },
      })
    }
    if (r.detailElement) {
      children.push({
        path: `${r.path}/detail/:id`,
        element: r.detailElement,
        handle: { title: `${r.title}详情`, showBack: true },
      })
    }
  })

  children.push({
    path: '*',
    element: <H5BizPlaceholder />,
    handle: { title: '功能迁移中', showBack: true },
  })

  return children
}
