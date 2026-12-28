import { Alert } from 'antd'
import { useLocation } from 'react-router-dom'
import BizCrudPage from '@/components/BizCrudPage'
import { ARAP_LABELS, ARAP_TYPE_BY_PATH, arapApi } from '@/api/modules/erp'

export default function ErpArapPage() {
  const location = useLocation()
  const arapType = ARAP_TYPE_BY_PATH[location.pathname] || 'AR_RECEIVABLE'
  const title = ARAP_LABELS[arapType] || arapType

  const api = {
    list: (params) => arapApi.list({ ...params, arapType }),
    create: (data) => arapApi.create({ ...data, arapType }),
    update: (id, data) => arapApi.update(id, { ...data, arapType }),
    remove: arapApi.remove,
  }

  return (
    <>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message={title}
        description={
          arapType === 'AR_RECEIPT' || arapType === 'AP_PAYMENT'
            ? '收/付款：勾稽单号填对应应收/应付单号（或进销单号），保存后自动核销已结/余额。'
            : '往来只读同步管家婆；本地可补录。余额=金额-已结。收付款勾稽后状态变为部分/已清。'
        }
      />
      <BizCrudPage
        key={arapType}
        title={title}
        permissions={{
          add: 'erp:arap:add',
          edit: 'erp:arap:edit',
          delete: 'erp:arap:delete',
        }}
        api={api}
        fields={[
          { name: 'billNo', label: '单号', type: 'text', search: true },
          { name: 'billDate', label: '日期', type: 'text', required: true },
          { name: 'partnerName', label: '往来单位', type: 'text', required: true, search: true },
          { name: 'amount', label: '金额', type: 'number', required: true },
          { name: 'settledAmount', label: '已结', type: 'number' },
          { name: 'balanceAmount', label: '余额', type: 'number', form: false },
          {
            name: 'status',
            label: '状态',
            type: 'select',
            search: true,
            options: [
              { label: '未结', value: 'OPEN' },
              { label: '部分', value: 'PART' },
              { label: '已清', value: 'CLEARED' },
              { label: '作废', value: 'VOID' },
            ],
          },
          { name: 'refBillType', label: '勾稽单据类型', type: 'text' },
          { name: 'refBillNo', label: '勾稽单号', type: 'text', search: true },
          { name: 'partnerId', label: '客商ID', type: 'number', table: false, form: false },
          { name: 'remark', label: '备注', type: 'textarea', table: false },
        ]}
      />
    </>
  )
}
