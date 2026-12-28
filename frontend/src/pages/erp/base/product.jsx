import { useEffect, useRef, useState } from 'react'
import BizCrudPage from '@/components/BizCrudPage'
import ErpMasterSyncButton from '@/components/ErpMasterSyncButton'
import { productApi } from '@/api/modules/erp'
import { dictDataApi } from '@/api/modules/dict'

const FALLBACK_UNITS = [
  { label: '件', value: '件' },
  { label: '盒', value: '盒' },
  { label: '瓶', value: '瓶' },
  { label: '箱', value: '箱' },
  { label: '坛', value: '坛' },
]

export default function ErpProductPage() {
  const reloadRef = useRef(null)
  const [unitOptions, setUnitOptions] = useState(FALLBACK_UNITS)

  const loadUnits = () => {
    dictDataApi.byCode('erp_unit')
      .then((list) => {
        const opts = (Array.isArray(list) ? list : []).map((u) => ({
          label: u.label || u.value,
          value: u.value,
        }))
        if (opts.length) setUnitOptions(opts)
      })
      .catch(() => {})
  }

  useEffect(() => {
    loadUnits()
  }, [])

  return (
    <BizCrudPage
      title="存货档案"
      permissions={{
        add: 'erp:product:add',
        edit: 'erp:product:edit',
        delete: 'erp:product:delete',
      }}
      api={productApi}
      onReady={({ reload }) => { reloadRef.current = reload }}
      toolbarExtra={(
        <ErpMasterSyncButton
          type="product"
          onDone={() => {
            reloadRef.current?.()
            loadUnits()
          }}
        />
      )}
      fields={[
        { name: 'productCode', label: '编码', type: 'text' },
        { name: 'productName', label: '品名', type: 'text', required: true, search: true },
        { name: 'spec', label: '规格', type: 'text' },
        { name: 'unit', label: '基本单位', type: 'select', options: unitOptions },
        { name: 'auxUnit1', label: '辅助单位', type: 'select', options: unitOptions },
        { name: 'unitRate1', label: '单位关系', type: 'number', precision: 4, min: 0, placeholder: '1辅助=N基本' },
        { name: 'series', label: '系列', type: 'text' },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
