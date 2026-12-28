import { useMemo } from 'react'
import { useSelector } from 'react-redux'
import H5BizGrid from '@/h5/components/H5BizGrid'
import { H5_BIZ_ROOTS, pickH5GridMenus } from '@/h5/config/bizMenus'
import { filterVisibleMenus } from '@/utils/menu'

export default function H5BizPage() {
  const menus = useSelector((s) => s.user.menus)
  const items = useMemo(
    () => pickH5GridMenus(filterVisibleMenus(menus || []), H5_BIZ_ROOTS),
    [menus],
  )

  return (
    <div className="h5-page">
      <h2 className="h5-section-title">业务</h2>
      <H5BizGrid items={items} emptyText="暂无业务菜单权限" />
    </div>
  )
}
