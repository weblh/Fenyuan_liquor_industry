/** /h5/purchase/order → /purchase/order */
export function h5ToPcPath(pathname = '') {
  const p = pathname.split('?')[0]
  if (p.startsWith('/h5/')) return p.slice(3) || '/'
  if (p === '/h5') return '/'
  return p
}

/** 去掉 /form /detail 后缀，得到列表 path */
export function h5ListPath(pathname = '') {
  return pathname.replace(/\/(form|detail)(\/[^/]*)?$/, '')
}
