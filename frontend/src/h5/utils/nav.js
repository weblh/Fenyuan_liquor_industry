/**
 * H5 二级页跳转：新增/编辑/详情
 * 顶栏标题经 location.state.tabTitle 传递
 */

export function h5OpenForm(navigate, listPath, { id, title, state } = {}) {
  const base = listPath.replace(/\/$/, '')
  const path = id != null ? `${base}/form/${id}` : `${base}/form`
  navigate(path, {
    state: {
      tabTitle: title || (id != null ? '编辑' : '新增'),
      ...state,
    },
  })
}

export function h5OpenDetail(navigate, listPath, id, { title, state } = {}) {
  const base = listPath.replace(/\/$/, '')
  navigate(`${base}/detail/${id}`, {
    state: {
      tabTitle: title || '详情',
      ...state,
    },
  })
}
