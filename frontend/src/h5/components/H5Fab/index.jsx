import { PlusOutlined } from '@ant-design/icons'

export default function H5Fab({ onClick, ariaLabel = '新增' }) {
  return (
    <button type="button" className="h5-fab" onClick={onClick} aria-label={ariaLabel}>
      <PlusOutlined />
    </button>
  )
}
