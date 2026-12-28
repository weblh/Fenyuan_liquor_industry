import { LeftOutlined } from '@ant-design/icons'
import { useNavigate } from 'react-router-dom'

export default function H5Header({
  title,
  showBack = false,
  onBack,
  right,
  left,
}) {
  const navigate = useNavigate()

  const handleBack = () => {
    if (onBack) {
      onBack()
      return
    }
    if (window.history.length > 1) navigate(-1)
    else navigate('/h5/home', { replace: true })
  }

  return (
    <header className="h5-header">
      <div className="h5-header__side">
        {left ||
          (showBack ? (
            <button type="button" className="h5-header__btn" onClick={handleBack} aria-label="返回">
              <LeftOutlined />
            </button>
          ) : null)}
      </div>
      <h1 className="h5-header__title">{title || ''}</h1>
      <div className="h5-header__side h5-header__side--right">{right || null}</div>
    </header>
  )
}
