import { Card, Col, Row, Typography } from 'antd'
import { useNavigate } from 'react-router-dom'

const { Title, Paragraph } = Typography

/**
 * 管家婆风格模块工作台：中区单据快捷入口
 */
export default function ErpWorkbench({ title, description, items = [] }) {
  const navigate = useNavigate()
  return (
    <div>
      <Title level={4} style={{ marginTop: 0 }}>{title}</Title>
      {description ? <Paragraph type="secondary">{description}</Paragraph> : null}
      <Row gutter={[16, 16]}>
        {items.map((item) => (
          <Col key={item.path} xs={12} sm={8} md={6} lg={4}>
            <Card
              hoverable
              onClick={() => navigate(item.path)}
              styles={{ body: { textAlign: 'center', minHeight: 88 } }}
            >
              <div style={{ fontSize: 16, fontWeight: 600, marginBottom: 6 }}>{item.label}</div>
              {item.hint ? <div style={{ color: '#888', fontSize: 12 }}>{item.hint}</div> : null}
            </Card>
          </Col>
        ))}
      </Row>
    </div>
  )
}
