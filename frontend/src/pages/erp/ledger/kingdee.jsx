import { Alert, Card, Col, Row, Typography } from 'antd'
import { Link } from 'react-router-dom'

const { Title, Paragraph, Text } = Typography

export default function LedgerKingdeePage() {
  const isCashier = typeof window !== 'undefined' && window.location.pathname.includes('/cashier/')

  return (
    <div>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message={isCashier ? '出纳管理 → 金蝶通道（S8）' : '总账管理 → 金蝶通道（S8）'}
        description="按确认纪要：不克隆管家婆总账/出纳 UI。凭证与银行流水在金蝶侧处理；本系统保留衔接入口与单据上的金蝶凭证号字段。"
      />
      <Title level={4}>{isCashier ? '出纳衔接' : '总账衔接'}</Title>
      <Paragraph type="secondary">
        账套：广东汾源酒业有限公司。ERP 进销存过账不自动生成金蝶凭证；可在单据备注/凭证号字段手工登记对照。
      </Paragraph>
      <Row gutter={[16, 16]}>
        <Col xs={24} md={8}>
          <Card title="凭证记录" size="small">
            <Paragraph>查看/管理已写金蝶凭证记录。</Paragraph>
            <Link to="/finance/kingdee-voucher">打开凭证记录</Link>
          </Card>
        </Col>
        <Col xs={24} md={8}>
          <Card title="金蝶账套" size="small">
            <Paragraph>账套与账号配置。</Paragraph>
            <Link to="/kingdee/account-set">账套</Link>
            {' · '}
            <Link to="/kingdee/credential">账号密码</Link>
          </Card>
        </Col>
        <Col xs={24} md={8}>
          <Card title="银行流水凭证" size="small">
            <Paragraph>出纳相关：银行流水生成/写入金蝶凭证。</Paragraph>
            <Link to="/kingdee/bank-voucher">银行流水凭证</Link>
          </Card>
        </Col>
      </Row>
      <Card size="small" style={{ marginTop: 16 }}>
        <Text strong>单据衔接：</Text>
        <Text> erp_bill.kingdee_voucher_no 可登记金蝶凭证号，用于对账；禁止反写管家婆。</Text>
      </Card>
    </div>
  )
}
