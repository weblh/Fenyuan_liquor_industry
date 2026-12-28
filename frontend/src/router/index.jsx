import { createBrowserRouter, Navigate } from 'react-router-dom'
import AuthGuard from './permission'
import MainLayout from '@/components/Layout'
import Login from '@/pages/Login'
import H5Shell from '@/h5/components/H5Shell'
import H5Login from '@/h5/pages/Login'
import H5Home from '@/h5/pages/Home'
import H5BizPage from '@/h5/pages/Biz'
import H5ProductionPage from '@/h5/pages/Production'
import H5MinePage from '@/h5/pages/Mine'
import H5ChatPage from '@/h5/pages/Chat'
import { buildH5BizRouteChildren } from '@/h5/routes/adminRoutes'
import Dashboard from '@/pages/Dashboard'
import SubDashboard from '@/pages/SubDashboard'
import UserPage from '@/pages/System/User'
import RolePage from '@/pages/System/Role'
import MenuPage from '@/pages/System/Menu'
import DeptPage from '@/pages/System/Dept'
import DictPage from '@/pages/System/Dict'
import DingTalkContactPage from '@/pages/System/DingTalk'
import ConfigPage from '@/pages/System/Config'
import OperLogPage from '@/pages/Log/Oper'
import LoginLogPage from '@/pages/Log/Login'
import OnlineSalePage from '@/pages/Business/OnlineSale'
import SalesRankPage from '@/pages/Business/SalesRank'
import InventoryPage from '@/pages/Business/Inventory'
import ProductStructurePage from '@/pages/Business/ProductStructure'
import CustomerDevPage from '@/pages/Business/CustomerDev'
import CustomerMaintainPage from '@/pages/Business/CustomerMaintain'
import PriceComparePage from '@/pages/Business/PriceCompare'
import OffsiteSalesPage from '@/pages/Business/OffsiteSales'
import CmCloudSyncPage from '@/pages/Business/CmCloudSync'
import ReceivablePage from '@/pages/Finance/Receivable'
import KingdeeVoucherPage from '@/pages/Finance/KingdeeVoucher'
import KingdeeCredentialPage from '@/pages/Kingdee/Credential'
import KingdeeAccountSetPage from '@/pages/Kingdee/AccountSet'
import BankVoucherPage from '@/pages/Kingdee/BankVoucher'
import SettingsPage from '@/pages/Settings'
import ErpBillPage from '@/pages/erp/bill'
import PurchaseWorkbench from '@/pages/erp/purchase/workbench'
import PurchaseBillPage from '@/pages/erp/purchase/bill'
import SalesWorkbench from '@/pages/erp/sales/workbench'
import StockWorkbench from '@/pages/erp/stock/workbench'
import ErpStockBalancePage from '@/pages/erp/stock/balance'
import ArapWorkbench from '@/pages/erp/arap/workbench'
import ErpArapPage from '@/pages/erp/arap'
import ErpPartnerPage from '@/pages/erp/base/partner'
import ErpProductPage from '@/pages/erp/base/product'
import ErpWarehousePage from '@/pages/erp/base/warehouse'
import ErpSettleMethodPage from '@/pages/erp/base/settleMethod'
import ErpProductPricePage from '@/pages/erp/base/productPrice'
import ErpCommonRemarkPage from '@/pages/erp/base/remark'
import ErpLineRemarkPage from '@/pages/erp/base/lineRemark'
import AccountContextPage from '@/pages/erp/base/accountContext'
import ErpReconcilePage from '@/pages/erp/base/reconcile'
import ErpRelationsFlowPage from '@/pages/erp/base/relationsFlow'
import ExpenseWorkbench from '@/pages/erp/expense/workbench'
import WmsWorkbench from '@/pages/erp/wms/workbench'
import MarketingWorkbench from '@/pages/erp/marketing/workbench'
import ProjectWorkbench from '@/pages/erp/project/workbench'
import ErpProjectListPage from '@/pages/erp/project/list'
import HrWorkbench from '@/pages/erp/hr/workbench'
import ErpEmployeeListPage from '@/pages/erp/hr/list'
import AssetWorkbench from '@/pages/erp/asset/workbench'
import ErpAssetListPage from '@/pages/erp/asset/list'
import LedgerKingdeePage from '@/pages/erp/ledger/kingdee'

const basename = import.meta.env.BASE_URL.replace(/\/$/, '') || undefined

const router = createBrowserRouter(
  [
    {
      path: '/login',
      element: <Login />,
    },
    {
      path: '/h5/login',
      element: <H5Login />,
    },
    {
      path: '/h5',
      element: (
        <AuthGuard>
          <H5Shell />
        </AuthGuard>
      ),
      children: [
        { index: true, element: <Navigate to="/h5/home" replace /> },
        { path: 'home', element: <H5Home />, handle: { title: '首页', showBack: false } },
        { path: 'biz', element: <H5BizPage />, handle: { title: '业务', showBack: false } },
        {
          path: 'production',
          element: <H5ProductionPage />,
          handle: { title: '生产', showBack: false },
        },
        { path: 'chat', element: <H5ChatPage />, handle: { title: '聊天', showBack: false } },
        { path: 'mine', element: <H5MinePage />, handle: { title: '我的', showBack: false } },
        ...buildH5BizRouteChildren(),
      ],
    },
    {
      path: '/',
      element: (
        <AuthGuard>
          <MainLayout />
        </AuthGuard>
      ),
      children: [
        { index: true, element: <Navigate to="/dashboard" replace /> },
        { path: 'dashboard', element: <Dashboard /> },
        { path: 'sub-dashboard', element: <SubDashboard /> },
        { path: 'system/user', element: <UserPage /> },
        { path: 'system/role', element: <RolePage /> },
        { path: 'system/menu', element: <MenuPage /> },
        { path: 'system/dept', element: <DeptPage /> },
        { path: 'system/dict', element: <DictPage /> },
        { path: 'system/dingtalk', element: <DingTalkContactPage /> },
        { path: 'system/config', element: <ConfigPage /> },
        { path: 'settings/config', element: <ConfigPage /> },
        { path: 'log/oper', element: <OperLogPage /> },
        { path: 'log/login', element: <LoginLogPage /> },
        { path: 'business/customer-maintain', element: <CustomerMaintainPage /> },
        { path: 'business/price-compare', element: <PriceComparePage /> },
        { path: 'business/offsite-sales', element: <OffsiteSalesPage /> },
        { path: 'business/online-sale', element: <OnlineSalePage /> },
        { path: 'business/sales-rank', element: <SalesRankPage /> },
        { path: 'business/inventory', element: <InventoryPage /> },
        { path: 'business/product-structure', element: <ProductStructurePage /> },
        { path: 'business/customer-dev', element: <CustomerDevPage /> },
        { path: 'business/cmcloud-sync', element: <CmCloudSyncPage /> },
        { path: 'finance/receivable', element: <ReceivablePage /> },
        { path: 'finance/kingdee-voucher', element: <KingdeeVoucherPage /> },
        { path: 'kingdee/credential', element: <KingdeeCredentialPage /> },
        { path: 'kingdee/account-set', element: <KingdeeAccountSetPage /> },
        { path: 'kingdee/bank-voucher', element: <BankVoucherPage /> },
        { path: 'settings', element: <SettingsPage /> },

        { path: 'base/partner', element: <ErpPartnerPage /> },
        { path: 'base/product', element: <ErpProductPage /> },
        { path: 'base/warehouse', element: <ErpWarehousePage /> },
        { path: 'base/settle-method', element: <ErpSettleMethodPage /> },
        { path: 'base/product-price', element: <ErpProductPricePage /> },
        { path: 'base/remark', element: <ErpCommonRemarkPage /> },
        { path: 'base/line-remark', element: <ErpLineRemarkPage /> },
        { path: 'base/account-context', element: <AccountContextPage /> },
        { path: 'base/reconcile', element: <ErpReconcilePage /> },
        { path: 'base/relations', element: <ErpRelationsFlowPage /> },

        { path: 'purchase/workbench', element: <PurchaseWorkbench /> },
        { path: 'purchase/req', element: <ErpBillPage /> },
        { path: 'purchase/order', element: <ErpBillPage /> },
        { path: 'purchase/est-in', element: <ErpBillPage /> },
        { path: 'purchase/bill', element: <PurchaseBillPage /> },
        { path: 'purchase/return', element: <ErpBillPage /> },
        { path: 'purchase/invoice', element: <ErpBillPage /> },
        { path: 'purchase/trade-fee', element: <ErpBillPage /> },
        { path: 'purchase/fee-alloc', element: <ErpBillPage /> },

        { path: 'sales/workbench', element: <SalesWorkbench /> },
        { path: 'sales/order', element: <ErpBillPage /> },
        { path: 'sales/bill', element: <ErpBillPage /> },
        { path: 'sales/return', element: <ErpBillPage /> },

        { path: 'stock/workbench', element: <StockWorkbench /> },
        { path: 'stock/in', element: <ErpBillPage /> },
        { path: 'stock/out', element: <ErpBillPage /> },
        { path: 'stock/transfer', element: <ErpBillPage /> },
        { path: 'stock/gain', element: <ErpBillPage /> },
        { path: 'stock/loss', element: <ErpBillPage /> },
        { path: 'stock/check', element: <ErpBillPage /> },
        { path: 'stock/balance', element: <ErpStockBalancePage /> },

        { path: 'arap/workbench', element: <ArapWorkbench /> },
        { path: 'arap/receivable', element: <ErpArapPage /> },
        { path: 'arap/payable', element: <ErpArapPage /> },
        { path: 'arap/receipt', element: <ErpArapPage /> },
        { path: 'arap/payment', element: <ErpArapPage /> },

        { path: 'wms/workbench', element: <WmsWorkbench /> },
        { path: 'marketing/workbench', element: <MarketingWorkbench /> },
        { path: 'expense/workbench', element: <ExpenseWorkbench /> },
        { path: 'project/workbench', element: <ProjectWorkbench /> },
        { path: 'project/list', element: <ErpProjectListPage /> },
        { path: 'hr/workbench', element: <HrWorkbench /> },
        { path: 'hr/list', element: <ErpEmployeeListPage /> },
        { path: 'asset/workbench', element: <AssetWorkbench /> },
        { path: 'asset/list', element: <ErpAssetListPage /> },
        { path: 'ledger/kingdee', element: <LedgerKingdeePage /> },
        { path: 'cashier/kingdee', element: <LedgerKingdeePage /> },
      ],
    },
    {
      path: '*',
      element: <Navigate to="/dashboard" replace />,
    },
  ],
  { basename },
)

export default router
