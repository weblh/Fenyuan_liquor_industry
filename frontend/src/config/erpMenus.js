/**
 * 管家婆云财贸+ 左侧模块顺序（docs/guanjiapo/module-map.md）
 * 后端菜单未入库 / 角色未授权时，前端按此补齐并重排。
 */
export const GJP_TOP_ORDER = [
  '/purchase',
  '/sales',
  '/stock',
  '/wms',
  '/project',
  '/marketing',
  '/arap',
  '/expense',
  '/ledger',
  '/cashier',
  '/hr',
  '/asset',
  '/base',
  '/business',
  '/finance',
  '/kingdee',
]

/** 采购～基础：核心进销存（与 FALLBACK / SQL 菜单一致） */
export const ERP_CORE_MENUS = [
  {
    id: 100,
    path: '/purchase',
    name: '采购管理',
    icon: 'ShoppingOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 101, path: '/purchase/workbench', name: '采购工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 102, path: '/purchase/req', name: '请购单', icon: 'FileAddOutlined', type: 1, visible: 1, status: 1 },
      { id: 103, path: '/purchase/order', name: '采购订单', icon: 'FileTextOutlined', type: 1, visible: 1, status: 1 },
      { id: 104, path: '/purchase/est-in', name: '估价入库单', icon: 'InboxOutlined', type: 1, visible: 1, status: 1 },
      { id: 105, path: '/purchase/bill', name: '采购单', icon: 'ProfileOutlined', type: 1, visible: 1, status: 1 },
      { id: 106, path: '/purchase/return', name: '采购退货单', icon: 'RollbackOutlined', type: 1, visible: 1, status: 1 },
      { id: 107, path: '/purchase/invoice', name: '采购开票', icon: 'AuditOutlined', type: 1, visible: 1, status: 1 },
      { id: 108, path: '/purchase/trade-fee', name: '购销费用单', icon: 'MoneyCollectOutlined', type: 1, visible: 1, status: 1 },
      { id: 109, path: '/purchase/fee-alloc', name: '采购费用分配单', icon: 'PartitionOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 110,
    path: '/sales',
    name: '销售管理',
    icon: 'ShopOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 111, path: '/sales/workbench', name: '销售工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 112, path: '/sales/order', name: '销售订单', icon: 'FileTextOutlined', type: 1, visible: 1, status: 1 },
      { id: 113, path: '/sales/bill', name: '销售单', icon: 'ShoppingCartOutlined', type: 1, visible: 1, status: 1 },
      { id: 114, path: '/sales/return', name: '销售退货单', icon: 'RollbackOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 120,
    path: '/stock',
    name: '库存管理',
    icon: 'DatabaseOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 121, path: '/stock/workbench', name: '库存工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 122, path: '/stock/in', name: '其它入库单', icon: 'LoginOutlined', type: 1, visible: 1, status: 1 },
      { id: 123, path: '/stock/out', name: '其它出库单', icon: 'LogoutOutlined', type: 1, visible: 1, status: 1 },
      { id: 125, path: '/stock/transfer', name: '调拨单', icon: 'SwapOutlined', type: 1, visible: 1, status: 1 },
      { id: 126, path: '/stock/gain', name: '报溢单', icon: 'PlusSquareOutlined', type: 1, visible: 1, status: 1 },
      { id: 127, path: '/stock/loss', name: '报损单', icon: 'MinusSquareOutlined', type: 1, visible: 1, status: 1 },
      { id: 124, path: '/stock/check', name: '盘点单', icon: 'DiffOutlined', type: 1, visible: 1, status: 1 },
      { id: 128, path: '/stock/balance', name: 'ERP库存余额', icon: 'BarChartOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 130,
    path: '/arap',
    name: '往来管理',
    icon: 'TransactionOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 131, path: '/arap/workbench', name: '往来工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 132, path: '/arap/receivable', name: '应收款', icon: 'RiseOutlined', type: 1, visible: 1, status: 1 },
      { id: 133, path: '/arap/payable', name: '应付款', icon: 'FallOutlined', type: 1, visible: 1, status: 1 },
      { id: 134, path: '/arap/receipt', name: '收款单', icon: 'PayCircleOutlined', type: 1, visible: 1, status: 1 },
      { id: 135, path: '/arap/payment', name: '付款单', icon: 'AccountBookOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 140,
    path: '/base',
    name: '基础设置',
    icon: 'ClusterOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 141, path: '/base/partner', name: '客商档案', icon: 'TeamOutlined', type: 1, visible: 1, status: 1 },
      { id: 142, path: '/base/product', name: '存货档案', icon: 'TagsOutlined', type: 1, visible: 1, status: 1 },
      { id: 143, path: '/base/warehouse', name: '仓库档案', icon: 'HomeOutlined', type: 1, visible: 1, status: 1 },
      { id: 147, path: '/base/remark', name: '常用摘要', icon: 'FileTextOutlined', type: 1, visible: 1, status: 1 },
      { id: 148, path: '/base/line-remark', name: '行摘要', icon: 'FormOutlined', type: 1, visible: 1, status: 1 },
      { id: 144, path: '/base/account-context', name: '账套上下文', icon: 'BankOutlined', type: 1, visible: 1, status: 1 },
      { id: 145, path: '/base/reconcile', name: '同步对账', icon: 'AuditOutlined', type: 1, visible: 1, status: 1 },
      { id: 146, path: '/base/relations', name: '表关联流程', icon: 'ApartmentOutlined', type: 1, visible: 1, status: 1 },

    ],
  },
]

/** P2/P3 占位模块 */
export const ERP_ENSURE_MENUS = [
  {
    id: 150,
    path: '/wms',
    name: '仓配管理',
    icon: 'CarOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [{ id: 151, path: '/wms/workbench', name: '仓配工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 }],
  },
  {
    id: 160,
    path: '/marketing',
    name: '营销管理',
    icon: 'FundOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [{ id: 161, path: '/marketing/workbench', name: '营销工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 }],
  },
  {
    id: 170,
    path: '/expense',
    name: '费用管理',
    icon: 'MoneyCollectOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [{ id: 171, path: '/expense/workbench', name: '费用工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 }],
  },
  {
    id: 180,
    path: '/project',
    name: '项目管理',
    icon: 'ProjectOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 181, path: '/project/workbench', name: '项目工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 182, path: '/project/list', name: '项目档案', icon: 'ProjectOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 190,
    path: '/hr',
    name: '人事管理',
    icon: 'IdcardOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 191, path: '/hr/workbench', name: '人事工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 192, path: '/hr/list', name: '员工档案', icon: 'IdcardOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 200,
    path: '/asset',
    name: '资产管理',
    icon: 'PropertySafetyOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [
      { id: 201, path: '/asset/workbench', name: '资产工作台', icon: 'AppstoreOutlined', type: 1, visible: 1, status: 1 },
      { id: 202, path: '/asset/list', name: '资产档案', icon: 'PropertySafetyOutlined', type: 1, visible: 1, status: 1 },
    ],
  },
  {
    id: 210,
    path: '/ledger',
    name: '总账管理',
    icon: 'BookOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [{ id: 211, path: '/ledger/kingdee', name: '总账走金蝶', icon: 'CloudOutlined', type: 1, visible: 1, status: 1 }],
  },
  {
    id: 220,
    path: '/cashier',
    name: '出纳管理',
    icon: 'WalletOutlined',
    type: 0,
    visible: 1,
    status: 1,
    children: [{ id: 221, path: '/cashier/kingdee', name: '出纳走金蝶', icon: 'BankOutlined', type: 1, visible: 1, status: 1 }],
  },
]

const NAME_ALIASES = {
  '/stock': '库存管理',
  '/base': '基础设置',
  '/ledger': '总账管理',
  '/cashier': '出纳管理',
}

function collectPaths(nodes = [], set = new Set()) {
  nodes.forEach((n) => {
    if (n.path) set.add(n.path)
    if (n.children?.length) collectPaths(n.children, set)
  })
  return set
}

function mergeMissingChildren(existing, catalogNode) {
  if (!catalogNode.children?.length) return existing
  const children = [...(existing.children || [])]
  const childPaths = new Set(children.map((c) => c.path).filter(Boolean))
  catalogNode.children.forEach((c) => {
    if (c.path && !childPaths.has(c.path)) {
      children.push(c)
      childPaths.add(c.path)
    }
  })
  return { ...existing, children }
}

/** 补齐缺失 ERP 模块，并按管家婆顺序重排顶层 */
export function ensureAndOrderErpMenus(list = []) {
  const paths = collectPaths(list)
  let next = list.map((m) => {
    const alias = m.path && NAME_ALIASES[m.path]
    const renamed = alias && m.name !== alias ? { ...m, name: alias } : m
    const catalog = [...ERP_CORE_MENUS, ...ERP_ENSURE_MENUS].find((c) => c.path === renamed.path)
    return catalog ? mergeMissingChildren(renamed, catalog) : renamed
  })

  const missing = [...ERP_CORE_MENUS, ...ERP_ENSURE_MENUS].filter((m) => m.path && !paths.has(m.path))
  if (missing.length) {
    const settingsIdx = next.findIndex((m) => m.name === '设置' || m.path === '/settings')
    if (settingsIdx >= 0) {
      next = [...next.slice(0, settingsIdx), ...missing, ...next.slice(settingsIdx)]
    } else {
      next = [...next, ...missing]
    }
  }

  const orderIndex = (path) => {
    const i = GJP_TOP_ORDER.indexOf(path)
    return i >= 0 ? i : 1000
  }
  const pinned = []
  const mid = []
  const tail = []
  next.forEach((m) => {
    if (m.path === '/dashboard') pinned.push(m)
    else if (m.name === '设置' || m.path === '/settings' || m.path === '/sub-dashboard') tail.push(m)
    else mid.push(m)
  })
  mid.sort((a, b) => orderIndex(a.path) - orderIndex(b.path) || (a.sort || 0) - (b.sort || 0))
  return [...pinned, ...mid, ...tail]
}

/** 扁平 path → 标题，供页签/面包屑兜底 */
export function buildErpRouteTitles() {
  const map = {}
  const walk = (nodes) => {
    nodes.forEach((n) => {
      if (n.path && n.name) map[n.path] = n.name
      if (n.children?.length) walk(n.children)
    })
  }
  walk([...ERP_CORE_MENUS, ...ERP_ENSURE_MENUS])
  return map
}

export const ERP_ROUTE_TITLES = buildErpRouteTitles()
