import { useEffect, useRef, useState } from 'react'
import { Form, Input, Button, message, ConfigProvider, App as AntApp } from 'antd'
import { UserOutlined, LockOutlined, SafetyOutlined } from '@ant-design/icons'
import { useDispatch, useSelector } from 'react-redux'
import { useNavigate, useSearchParams } from 'react-router-dom'
import zhCN from 'antd/locale/zh_CN'
import { getDingtalkConfig } from '@/api/modules/auth'
import { fetchCaptcha, login, dingtalkLogin, fetchUserInfo } from '@/store/modules/user'
import {
  corpIdFromQuery,
  isInDingTalk,
  requestDingTalkAuthCode,
} from '@/utils/dingtalkAuth'
import { h5AntdTheme } from '@/h5/theme'
import '@/h5/styles/h5-app.css'

function H5LoginInner() {
  const dispatch = useDispatch()
  const navigate = useNavigate()
  const [searchParams] = useSearchParams()
  const title = useSelector((s) => s.app.title)
  const captcha = useSelector((s) => s.user.captcha)
  const token = useSelector((s) => s.user.token)
  const [loading, setLoading] = useState(false)
  const [ssoLoading, setSsoLoading] = useState(false)
  const [ssoHint, setSsoHint] = useState('')
  const [dingEnabled, setDingEnabled] = useState(false)
  const [showPasswordForm, setShowPasswordForm] = useState(!isInDingTalk())
  const [denied, setDenied] = useState(false)
  const [form] = Form.useForm()
  const ssoTriedRef = useRef(false)

  const redirectTo = searchParams.get('redirect') || '/h5/home'

  const loadCaptcha = () => {
    dispatch(fetchCaptcha())
  }

  useEffect(() => {
    document.documentElement.setAttribute('data-app', 'h5')
    loadCaptcha()
    return () => {
      document.documentElement.removeAttribute('data-app')
    }
  }, [])

  useEffect(() => {
    if (token) {
      navigate(redirectTo, { replace: true })
    }
  }, [token, redirectTo, navigate])

  const finishSso = async (authCode) => {
    await dispatch(dingtalkLogin({ authCode })).unwrap()
    await dispatch(fetchUserInfo()).unwrap()
    message.success('钉钉登录成功')
    navigate(redirectTo, { replace: true })
  }

  const tryDingTalkSso = async ({ silent } = { silent: false }) => {
    setSsoLoading(true)
    setDenied(false)
    setSsoHint('正在通过钉钉身份登录…')
    try {
      const cfg = await getDingtalkConfig()
      const enabled = Boolean(cfg?.enabled)
      setDingEnabled(enabled)
      if (!enabled) {
        setSsoHint('')
        setShowPasswordForm(true)
        if (!silent) message.info('钉钉免登未启用，请使用账号密码')
        return
      }

      if (!isInDingTalk()) {
        setSsoHint('请在钉钉内打开本应用以使用免登')
        setShowPasswordForm(true)
        if (!silent) message.warning('当前不在钉钉客户端内')
        return
      }

      const corpId = corpIdFromQuery(searchParams) || cfg.corpId
      const clientId = cfg.clientId
      if (!corpId || !clientId) {
        setSsoHint('钉钉配置不完整，请联系管理员')
        setShowPasswordForm(true)
        return
      }

      const authCode = await requestDingTalkAuthCode({ corpId, clientId })
      await finishSso(authCode)
    } catch (e) {
      const msg = e?.message || '钉钉免登失败'
      const noPerm = msg.includes('无权限')
      setDenied(noPerm)
      setSsoHint(noPerm ? '无权限，请联系管理员开通钉钉登录' : msg)
      // 白名单拒绝时默认不展示密码框，避免误导；其它失败可回落账号密码
      setShowPasswordForm(!noPerm)
      if (!silent && !noPerm && !String(msg).includes('请求失败')) {
        message.error(msg)
      }
    } finally {
      setSsoLoading(false)
    }
  }

  useEffect(() => {
    if (token || ssoTriedRef.current) return
    ssoTriedRef.current = true
    if (isInDingTalk()) {
      tryDingTalkSso({ silent: true })
    } else {
      getDingtalkConfig()
        .then((cfg) => setDingEnabled(Boolean(cfg?.enabled)))
        .catch(() => {})
    }
  }, [token])

  const onFinish = async (values) => {
    setLoading(true)
    try {
      const captchaKey = captcha?.captchaKey || captcha?.uuid || captcha?.key
      await dispatch(
        login({
          username: values.username,
          password: values.password,
          captcha: values.captcha,
          captchaKey,
        }),
      ).unwrap()
      await dispatch(fetchUserInfo()).unwrap()
      message.success('登录成功')
      navigate(redirectTo, { replace: true })
    } catch {
      loadCaptcha()
      form.setFieldsValue({ captcha: undefined })
    } finally {
      setLoading(false)
    }
  }

  const captchaImg =
    captcha?.captchaImage ||
    captcha?.img ||
    captcha?.image ||
    (captcha?.base64
      ? captcha.base64.startsWith('data:')
        ? captcha.base64
        : `data:image/png;base64,${captcha.base64}`
      : null)

  return (
    <div className="h5-login">
      <div className="h5-login__card">
        <div className="h5-login__brand">
          <img src={`${import.meta.env.BASE_URL}logo.png`} alt="logo" className="h5-login__mark" />
          <h1 className="h5-login__title">{title}</h1>
          <p className="h5-login__sub">钉钉移动端登录</p>
        </div>

        {(ssoLoading || ssoHint) && (
          <div className="h5-login__sso" role="status">
            {ssoLoading ? '正在通过钉钉身份登录…' : ssoHint}
          </div>
        )}

        {dingEnabled && isInDingTalk() && !denied && (
          <Button
            type="primary"
            block
            loading={ssoLoading}
            disabled={ssoLoading}
            onClick={() => tryDingTalkSso({ silent: false })}
            style={{ marginBottom: showPasswordForm ? 16 : 0 }}
          >
            钉钉一键登录
          </Button>
        )}

        {denied && !showPasswordForm && (
          <Button type="link" block onClick={() => setShowPasswordForm(true)}>
            改用账号密码登录
          </Button>
        )}

        {showPasswordForm && (
          <Form form={form} size="large" onFinish={onFinish} initialValues={{ username: 'admin' }}>
            <Form.Item name="username" rules={[{ required: true, message: '请输入用户名' }]}>
              <Input prefix={<UserOutlined />} placeholder="用户名" allowClear />
            </Form.Item>
            <Form.Item name="password" rules={[{ required: true, message: '请输入密码' }]}>
              <Input.Password prefix={<LockOutlined />} placeholder="密码" />
            </Form.Item>
            <Form.Item style={{ marginBottom: 20 }}>
              <div className="h5-login__captcha">
                <Form.Item name="captcha" noStyle rules={[{ required: true, message: '请输入验证码' }]}>
                  <Input prefix={<SafetyOutlined />} placeholder="验证码" />
                </Form.Item>
                <div className="h5-login__captcha-img" onClick={loadCaptcha} title="点击刷新">
                  {captchaImg ? <img src={captchaImg} alt="验证码" /> : <span>刷新</span>}
                </div>
              </div>
            </Form.Item>
            <Form.Item>
              <Button type="primary" htmlType="submit" block loading={loading}>
                账号密码登录
              </Button>
            </Form.Item>
          </Form>
        )}
      </div>
    </div>
  )
}

export default function H5Login() {
  return (
    <ConfigProvider locale={zhCN} theme={h5AntdTheme}>
      <AntApp>
        <H5LoginInner />
      </AntApp>
    </ConfigProvider>
  )
}
