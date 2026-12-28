/**
 * 列表工具栏「更多」菜单项
 * @param {{ key: string, label: string, onClick?: Function, danger?: boolean, disabled?: boolean }[]} items
 */
export function buildH5BizMoreItems(items = []) {
  return (items || []).filter(Boolean).map((item) => ({
    key: item.key,
    label: item.label,
    danger: item.danger,
    disabled: item.disabled,
    onClick: item.onClick,
  }))
}
