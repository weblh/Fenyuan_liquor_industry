import {
  AppstoreOutlined,
  HomeOutlined,
  MessageOutlined,
  ShoppingOutlined,
  UserOutlined,
} from '@ant-design/icons'

/**
 * 底部 Tab：首页 / 业务 / 生产 / 聊天 / 我的
 * hideChat=true 时隐藏「聊天」（议价构建等场景）
 */
export function getH5Tabs({ hideChat = true } = {}) {
  const tabs = [
    { key: 'home', path: '/h5/home', label: '首页', icon: HomeOutlined },
    { key: 'biz', path: '/h5/biz', label: '业务', icon: ShoppingOutlined },
    { key: 'production', path: '/h5/production', label: '生产', icon: AppstoreOutlined },
    { key: 'chat', path: '/h5/chat', label: '聊天', icon: MessageOutlined, hidden: hideChat },
    { key: 'mine', path: '/h5/mine', label: '我的', icon: UserOutlined },
  ]
  return tabs.filter((t) => !t.hidden)
}

/** Tab 根路径集合（显示底栏） */
export function getH5TabRootPaths(opts) {
  return getH5Tabs(opts).map((t) => t.path)
}
