import { Tag, Button, Checkbox } from 'antd'

/**
 * 卡片列表项：主键 + 状态标签 + 次要字段两列 + 脚部操作
 */
export default function H5ListCard({
  title,
  tags = [],
  fields = [],
  actions = [],
  selectable,
  checked,
  onCheckChange,
  onClick,
}) {
  return (
    <article className="h5-list-card" onClick={onClick} role={onClick ? 'button' : undefined}>
      <div className="h5-list-card__head">
        <div style={{ display: 'flex', gap: 8, alignItems: 'flex-start', minWidth: 0 }}>
          {selectable ? (
            <Checkbox
              checked={checked}
              onClick={(e) => e.stopPropagation()}
              onChange={(e) => onCheckChange?.(e.target.checked)}
            />
          ) : null}
          <h3 className="h5-list-card__title">{title}</h3>
        </div>
        {tags?.length ? (
          <div className="h5-list-card__tags">
            {tags.slice(0, 2).map((t) => (
              <Tag key={t.key || t.label} color={t.color}>
                {t.label}
              </Tag>
            ))}
          </div>
        ) : null}
      </div>

      {fields?.length ? (
        <div className="h5-list-card__grid">
          {fields.map((f) => (
            <div key={f.key || f.label} className="h5-list-card__field">
              <span className="h5-list-card__label">{f.label}</span>
              <div className="h5-list-card__value">{f.value ?? '—'}</div>
            </div>
          ))}
        </div>
      ) : null}

      {actions?.length ? (
        <div className="h5-list-card__footer" onClick={(e) => e.stopPropagation()}>
          {actions.map((a) => (
            <Button
              key={a.key || a.label}
              type={a.type || 'default'}
              danger={a.danger}
              size="middle"
              onClick={a.onClick}
            >
              {a.label}
            </Button>
          ))}
        </div>
      ) : null}
    </article>
  )
}
