/** 是否 H5 路由（basename=/fyl 时 pathname 为 /h5/...） */
export function isH5Path(pathname = '') {
  return pathname === '/h5' || pathname.startsWith('/h5/')
}

export function h5LoginPath(redirect) {
  if (!redirect || !isH5Path(redirect)) return '/h5/login'
  return `/h5/login?redirect=${encodeURIComponent(redirect)}`
}

/** PC 业务 path → H5 列表 path */
export function toH5BizPath(pcPath = '') {
  const p = pcPath.startsWith('/') ? pcPath : `/${pcPath}`
  if (p.startsWith('/h5/')) return p
  return `/h5${p}`
}

/** H5 列表 path → PC path（去 /h5 前缀） */
export function toPcBizPath(h5Path = '') {
  if (h5Path.startsWith('/h5/')) return h5Path.slice(3) || '/'
  return h5Path
}
