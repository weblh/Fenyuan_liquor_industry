import { useEffect, useMemo, useState } from 'react'
import { Button, Modal, Spin, message } from 'antd'
import { useNavigate, useLocation } from 'react-router-dom'
import H5ListToolbar from '@/h5/components/H5ListToolbar'
import H5ListCard from '@/h5/components/H5ListCard'
import H5Fab from '@/h5/components/H5Fab'
import { buildH5BizMoreItems } from '@/h5/utils/moreItems'
import { h5OpenDetail, h5OpenForm } from '@/h5/utils/nav'
import usePermission from '@/hooks/usePermission'

/**
 * 通用 H5 卡片列表
 * fields: [{ name, label, search, card, primary, tag, tagColorMap }]
 */
export default function H5BizListPage({
  title,
  api,
  fields,
  permissions = {},
  rowKey = 'id',
  primaryField,
  searchPlaceholder,
}) {
  const navigate = useNavigate()
  const location = useLocation()
  const listPath = location.pathname.replace(/\/(form|detail)(\/.*)?$/, '')
  const { hasPerm } = usePermission()

  const [loading, setLoading] = useState(false)
  const [data, setData] = useState([])
  const [keyword, setKeyword] = useState('')
  const [selected, setSelected] = useState([])

  const searchField = fields.find((f) => f.search) || fields[0]
  const primary = primaryField || fields.find((f) => f.primary)?.name || fields[0]?.name
  const tagField = fields.find((f) => f.tag)
  const cardFields = fields.filter((f) => f.card !== false && f.name !== primary && !f.tag)

  const canAdd = !permissions.add || hasPerm(permissions.add)
  const canEdit = !permissions.edit || hasPerm(permissions.edit)
  const canDelete = !permissions.delete || hasPerm(permissions.delete)

  const fetchList = async () => {
    setLoading(true)
    try {
      const params = { current: 1, size: 50 }
      if (keyword && searchField?.name) params[searchField.name] = keyword
      const res = await api.list(params)
      const list = res?.records || res?.list || (Array.isArray(res) ? res : [])
      setData(list)
      setSelected([])
    } catch {
      setData([])
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchList()
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [])

  const moreItems = useMemo(
    () =>
      buildH5BizMoreItems([
        { key: 'reload', label: '刷新', onClick: () => fetchList() },
        canDelete && selected.length
          ? {
              key: 'batch-delete',
              label: `删除已选(${selected.length})`,
              danger: true,
              onClick: () => {
                Modal.confirm({
                  title: `确认删除 ${selected.length} 条？`,
                  onOk: async () => {
                    for (const id of selected) {
                      await api.remove(id)
                    }
                    message.success('已删除')
                    fetchList()
                  },
                })
              },
            }
          : null,
      ]),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [selected, canDelete, keyword],
  )

  return (
    <div className="h5-page">
      <H5ListToolbar
        keyword={keyword}
        onKeywordChange={setKeyword}
        onSearch={fetchList}
        placeholder={searchPlaceholder || `搜索${searchField?.label || title || ''}`}
        moreItems={moreItems}
      />

      <Spin spinning={loading}>
        {!data.length && !loading ? (
          <div className="h5-empty-tip">暂无数据</div>
        ) : (
          data.map((row) => {
            const id = row[rowKey]
            const tags = []
            if (tagField) {
              const raw = row[tagField.name]
              const label =
                tagField.options?.find((o) => o.value === raw)?.label || raw || '—'
              tags.push({
                key: tagField.name,
                label,
                color: tagField.tagColorMap?.[raw] || 'blue',
              })
            }
            return (
              <H5ListCard
                key={id}
                title={row[primary] ?? id}
                tags={tags}
                selectable={canDelete}
                checked={selected.includes(id)}
                onCheckChange={(checked) => {
                  setSelected((prev) =>
                    checked ? [...prev, id] : prev.filter((x) => x !== id),
                  )
                }}
                fields={cardFields.slice(0, 4).map((f) => ({
                  key: f.name,
                  label: f.label,
                  value:
                    f.options?.find((o) => o.value === row[f.name])?.label ??
                    row[f.name] ??
                    '—',
                }))}
                actions={[
                  canEdit
                    ? {
                        key: 'edit',
                        label: '编辑',
                        onClick: () =>
                          h5OpenForm(navigate, listPath, {
                            id,
                            title: `编辑${title || ''}`,
                          }),
                      }
                    : null,
                  {
                    key: 'detail',
                    label: '详情',
                    type: 'primary',
                    onClick: () =>
                      h5OpenDetail(navigate, listPath, id, {
                        title: `${title || ''}详情`,
                      }),
                  },
                ].filter(Boolean)}
              />
            )
          })
        )}
      </Spin>

      {selected.length ? (
        <div className="h5-batch-bar">
          <span style={{ fontSize: 13, color: 'var(--h5-color-text-secondary)' }}>
            已选 {selected.length}
          </span>
          <Button
            danger
            onClick={() => {
              Modal.confirm({
                title: `确认删除 ${selected.length} 条？`,
                onOk: async () => {
                  for (const id of selected) await api.remove(id)
                  message.success('已删除')
                  fetchList()
                },
              })
            }}
          >
            批量删除
          </Button>
        </div>
      ) : null}

      {canAdd ? (
        <H5Fab
          onClick={() => h5OpenForm(navigate, listPath, { title: `新增${title || ''}` })}
        />
      ) : null}
    </div>
  )
}
