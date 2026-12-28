import { useEffect, useState } from 'react'
import { Form, Input, InputNumber, Select, Spin, message } from 'antd'
import { useNavigate, useParams } from 'react-router-dom'
import H5FormPage from '@/h5/components/H5FormPage'

export default function H5BizFormPage({ title, api, fields, rowKey = 'id' }) {
  const { id } = useParams()
  const navigate = useNavigate()
  const [form] = Form.useForm()
  const [loading, setLoading] = useState(!!id)
  const [submitting, setSubmitting] = useState(false)
  const formFields = fields.filter((f) => f.form !== false)

  useEffect(() => {
    if (!id) return
    let cancelled = false
    ;(async () => {
      setLoading(true)
      try {
        const detail = api.detail ? await api.detail(id) : api.get ? await api.get(id) : null
        const row = detail || (await api.list({ current: 1, size: 1, [rowKey]: id }))?.records?.[0]
        if (!cancelled && row) form.setFieldsValue(row)
      } finally {
        if (!cancelled) setLoading(false)
      }
    })()
    return () => {
      cancelled = true
    }
  }, [id])

  const renderControl = (field) => {
    if (field.type === 'number') {
      return <InputNumber style={{ width: '100%' }} precision={field.precision ?? 2} min={field.min} />
    }
    if (field.type === 'textarea') {
      return <Input.TextArea rows={3} />
    }
    if (field.type === 'select') {
      return <Select allowClear options={field.options || []} placeholder={`请选择${field.label}`} />
    }
    return <Input allowClear placeholder={`请输入${field.label}`} />
  }

  const onSubmit = async () => {
    const values = await form.validateFields()
    setSubmitting(true)
    try {
      if (id) {
        await api.update(id, values)
        message.success('更新成功')
      } else {
        await api.create(values)
        message.success('新增成功')
      }
      navigate(-1)
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <H5FormPage
      submitting={submitting}
      onCancel={() => navigate(-1)}
      onSubmit={onSubmit}
      submitText={id ? '保存' : '提交'}
    >
      <Spin spinning={loading}>
        <Form form={form} layout="vertical" requiredMark="optional">
          {formFields.map((field) => (
            <Form.Item
              key={field.name}
              name={field.name}
              label={field.label}
              rules={field.required ? [{ required: true, message: `请填写${field.label}` }] : undefined}
            >
              {renderControl(field)}
            </Form.Item>
          ))}
        </Form>
      </Spin>
    </H5FormPage>
  )
}
