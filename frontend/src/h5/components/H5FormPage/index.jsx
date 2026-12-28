import { Button } from 'antd'

/**
 * 二级全屏表单/详情壳：禁止 Modal/Drawer 承载业务表单
 */
export default function H5FormPage({
  children,
  footer,
  submitting,
  onCancel,
  onSubmit,
  submitText = '保存',
  cancelText = '取消',
  showFooter = true,
}) {
  return (
    <div className="h5-form-page">
      <div className="h5-form-page__body">{children}</div>
      {showFooter
        ? footer || (
            <div className="h5-form-page__footer">
              <Button onClick={onCancel}>{cancelText}</Button>
              <Button type="primary" loading={submitting} onClick={onSubmit}>
                {submitText}
              </Button>
            </div>
          )
        : null}
    </div>
  )
}
