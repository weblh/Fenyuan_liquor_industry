import { Alert } from 'antd'
import { useLocation } from 'react-router-dom'

const HINTS = {
  '/project/workbench': { title: '项目管理', stage: 'S7', extra: '酒业经营体弱相关，菜单占位；确认需求后再开单据。' },
  '/hr/workbench': { title: '人事管理', stage: 'S7', extra: '菜单占位；人事不在本期核心逆向范围。' },
  '/asset/workbench': { title: '资产管理', stage: 'S7', extra: '菜单占位；资产不在本期核心逆向范围。' },
  '/ledger/kingdee': { title: '总账', stage: 'S8', extra: '总账不重复造，请使用金蝶通道（凭证记录/账套）。' },
  '/cashier/kingdee': { title: '出纳', stage: 'S8', extra: '出纳不重复造，请使用金蝶银行流水凭证。' },
}

export default function ErpPlaceholderPage() {
  const { pathname } = useLocation()
  const meta = HINTS[pathname] || { title: pathname, stage: '后续' }
  return (
    <Alert
      type="info"
      showIcon
      message={`${meta.title}（路线图 ${meta.stage}）`}
      description={meta.extra || '菜单已预留，业务单据将按 docs/guanjiapo/roadmap.md 分期落地。'}
    />
  )
}
