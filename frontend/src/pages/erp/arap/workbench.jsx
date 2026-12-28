import ErpWorkbench from '../Workbench'

export default function ArapWorkbench() {
  return (
    <ErpWorkbench
      title="往来管理"
      description="进销过账生成应收/应付；收付款填勾稽单号自动核销已结"
      items={[
        { path: '/arap/receivable', label: '应收款' },
        { path: '/arap/payable', label: '应付款' },
        { path: '/arap/receipt', label: '收款单', hint: '核销应收' },
        { path: '/arap/payment', label: '付款单', hint: '核销应付' },
        { path: '/base/relations', label: '表关联流程' },
        { path: '/finance/receivable', label: '财务应收（旧）' },
      ]}
    />
  )
}
