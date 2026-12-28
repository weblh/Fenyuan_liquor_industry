import { Alert, Card, Col, Divider, Row, Space, Tag, Typography } from 'antd'
import { Link } from 'react-router-dom'
import styles from './relationsFlow.module.css'

const { Title, Paragraph, Text } = Typography

function Box({ title, sub, color = '#1677ff', to }) {
  const inner = (
    <div className={styles.box} style={{ borderColor: color }}>
      <div className={styles.boxTitle}>{title}</div>
      {sub && <div className={styles.boxSub}>{sub}</div>}
    </div>
  )
  return to ? <Link to={to}>{inner}</Link> : inner
}

function Arrow({ label }) {
  return (
    <div className={styles.arrow}>
      <span>{label || '↓'}</span>
    </div>
  )
}

export default function ErpRelationsFlowPage() {
  return (
    <div className={styles.page}>
      <Alert
        type="info"
        showIcon
        style={{ marginBottom: 16 }}
        message="管家婆逆向 · 表关联流程图"
        description={
          <>
            完整 Mermaid 图见仓库 <Text code>docs/guanjiapo/table-relations.md</Text>
            。过账规则：凡进销有数量变动 → 写库存台账；采购/销售进出货 → 往来勾稽。
          </>
        }
      />

      <Title level={4}>一、主档 → 单据 → 过账副作用</Title>
      <Paragraph type="secondary">
        录入或同步采购/销售单时挂主档 ID；过账后分叉到往来与库存。
      </Paragraph>

      <div className={styles.flow}>
        <Row gutter={[12, 12]} justify="center">
          <Col><Box title="erp_partner" sub="客商 partner_id" color="#08979c" to="/base/partner" /></Col>
          <Col><Box title="erp_product" sub="存货 product_id" color="#08979c" to="/base/product" /></Col>
          <Col><Box title="erp_warehouse" sub="仓库 warehouse_id" color="#08979c" to="/base/warehouse" /></Col>
        </Row>
        <Arrow label="保存单据时绑定 ID + 名称" />
        <Row gutter={12} justify="center">
          <Col>
            <Box title="erp_bill" sub="统一单据头 bill_type / status" color="#1677ff" />
          </Col>
          <Col>
            <Box title="erp_bill_line" sub="1:N bill_id → 行" color="#1677ff" />
          </Col>
        </Row>
        <Arrow label="下推：ref_bill_id + ref_bill_type + ref_bill_no" />
        <Row justify="center">
          <Col><Box title="上游 / 下游 erp_bill" sub="请购→订单→采购单→退货；订单→销货→退货" color="#722ed1" /></Col>
        </Row>
        <Arrow label="过账 POSTED（本地审核或同步落库）" />
        <Row gutter={[12, 12]} justify="center">
          <Col>
            <Box title="erp_arap_bill" sub="ref 勾稽 · 应付/应收" color="#d46b08" to="/arap/workbench" />
          </Col>
          <Col>
            <Box title="erp_stock_ledger" sub="±qty 台账" color="#389e0d" />
          </Col>
          <Col>
            <Box title="erp_stock_balance" sub="存货+仓库余额" color="#389e0d" to="/stock/balance" />
          </Col>
        </Row>
      </div>

      <Divider />

      <Title level={4}>二、采购数量 → 库存</Title>
      <Space wrap size={[8, 8]} style={{ marginBottom: 12 }}>
        <Tag color="green">采购单 +qty</Tag>
        <Tag color="green">估价入库 +qty</Tag>
        <Tag color="red">采购退货 -qty</Tag>
        <Tag>请购/订单/开票/费用 = 0</Tag>
      </Space>
      <Card size="small" className={styles.chain}>
        <Text>请购</Text><Text type="secondary"> → </Text>
        <Text>采购订单</Text><Text type="secondary"> → </Text>
        <Text strong>采购单（入库+应付）</Text><Text type="secondary"> → </Text>
        <Text>采购退货（出库）</Text>
        <div style={{ marginTop: 8 }}>
          <Link to="/purchase/bill">去采购单</Link>
          {' · '}
          <Link to="/purchase/workbench">采购工作台</Link>
        </div>
      </Card>

      <Divider />

      <Title level={4}>三、销售数量 → 库存</Title>
      <Space wrap size={[8, 8]} style={{ marginBottom: 12 }}>
        <Tag color="red">销售单 -qty</Tag>
        <Tag color="green">销售退货 +qty</Tag>
        <Tag>销售订单 = 0</Tag>
      </Space>
      <Card size="small" className={styles.chain}>
        <Text>销售订单</Text><Text type="secondary"> → </Text>
        <Text strong>销售单（出库+应收）</Text><Text type="secondary"> → </Text>
        <Text>销售退货（入库）</Text>
        <div style={{ marginTop: 8 }}>
          <Link to="/sales/bill">去销售单</Link>
          {' · '}
          <Link to="/sales/workbench">销售工作台</Link>
        </div>
      </Card>

      <Divider />

      <Title level={4}>四、调拨 / 盘点 / 收付款</Title>
      <Card size="small" className={styles.chain} style={{ marginBottom: 12 }}>
        <Text strong>调拨</Text>：出仓 −qty、入仓 +qty（头字段出仓 + 入仓）
        <br />
        <Text strong>盘点</Text>：行数量=实盘；过账差额=实盘−当前余额
        <br />
        <Text strong>收/付款</Text>：勾稽单号 → 核销应收/应付已结，余额到 0 变已清
        <br />
        <Text strong>费用</Text>：上游填采购单号过账 → 按行权重分摊库存成本（数量不变）
      </Card>

      <Divider />

      <Title level={4}>五、键一览</Title>
      <Card size="small">
        <ul className={styles.keys}>
          <li><Text code>partner_id</Text> / <Text code>product_id</Text> / <Text code>warehouse_id</Text> → 主档</li>
          <li><Text code>ref_bill_id</Text> + <Text code>ref_bill_type</Text> + <Text code>ref_bill_no</Text> → 上下游单据</li>
          <li><Text code>arap.ref_bill_type + ref_bill_no</Text> → 进销勾稽</li>
          <li><Text code>stock_ledger.bill_id</Text> → 过账单；余额按存货+仓库汇总</li>
          <li><Text code>bill_type + source_bill_no</Text> → 管家婆同步幂等</li>
        </ul>
      </Card>
    </div>
  )
}
