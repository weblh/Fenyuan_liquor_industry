/**
 * H5「业务 / 生产」宫格分组
 * path 对齐 PC 菜单；跳转时加 /h5 前缀
 */

/** 业务 Tab：进销存 / 往来 / 经营分析 / 系统等 */
export const H5_BIZ_ROOTS = [
  '/purchase',
  '/sales',
  '/stock',
  '/arap',
  '/expense',
  '/marketing',
  '/business',
  '/finance',
  '/base',
  '/kingdee',
  '/system',
  '/settings',
  '/log',
  '/dashboard',
]

/** 生产 Tab：仓配 / 项目 / 人事 / 资产等现场向模块 */
export const H5_PRODUCTION_ROOTS = [
  '/wms',
  '/project',
  '/hr',
  '/asset',
  '/ledger',
  '/cashier',
]

function collectLeafMenus(nodes = [], roots, acc = []) {
  nodes.forEach((node) => {
    const path = node.path || ''
    const matched = roots.some((r) => path === r || path.startsWith(`${r}/`))
    if (!matched) return
    if (node.children?.length) {
      collectLeafMenus(node.children, roots, acc)
      return
    }
    if (node.type === 2 || node.type === '2') return
    if (node.visible === 0 || node.visible === '0' || node.visible === false) return
    if (path && node.name) {
      acc.push({
        path,
        name: node.name,
        icon: node.icon,
        id: node.id,
      })
    }
  })
  return acc
}

/** 从用户菜单按分组抽出叶子入口 */
export function pickH5GridMenus(menus = [], roots = H5_BIZ_ROOTS) {
  return collectLeafMenus(menus, roots)
}
