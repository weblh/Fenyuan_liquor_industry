import BizCrudPage from '@/components/BizCrudPage'
import { productPriceApi } from '@/api/modules/erp'

export default function ErpProductPricePage() {
  return (
    <BizCrudPage
      title="存货售价"
      permissions={{
        add: 'erp:price:add',
        edit: 'erp:price:edit',
        delete: 'erp:price:delete',
      }}
      api={productPriceApi}
      fields={[
        { name: 'productCode', label: '存货编码', type: 'text', search: true },
        { name: 'productName', label: '存货全名', type: 'text', required: true, search: true },
        { name: 'unit', label: '单位', type: 'text' },
        { name: 'retailPrice', label: '参考零售价', type: 'number' },
        { name: 'minPrice', label: '最低售价', type: 'number' },
        { name: 'wholesalePrice1', label: '一级批发价', type: 'number' },
        { name: 'wholesalePrice2', label: '二级批发价', type: 'number', table: false },
        { name: 'wholesalePrice3', label: '三级批发价', type: 'number', table: false },
        { name: 'lastPurchasePrice', label: '最近采购价', type: 'number' },
        { name: 'lastSalePrice', label: '最近售价', type: 'number', table: false },
        { name: 'refCost', label: '参考成本', type: 'number', table: false },
        { name: 'avgCost', label: '成本均价', type: 'number', table: false },
        { name: 'remark', label: '备注', type: 'textarea', table: false },
      ]}
    />
  )
}
