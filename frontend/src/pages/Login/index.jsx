import { useEffect, useRef, useState } from 'react'
import { Form, Input, Button, Card, Tabs, message } from 'antd'
import { UserOutlined, LockOutlined, SafetyOutlined } from '@ant-design/icons'
import { useDispatch, useSelector } from 'react-redux'
import { useNavigate, useSearchParams } from 'react-router-dom'
import { getDingtalkConfig } from '@/api/modules/auth'
import { fetchCaptcha, login, dingtalkLogin, fetchUserInfo } from '@/store/modules/user'
import {
  corpIdFromQuery,
  isInDingTalk,
  requestDingTalkAuthCode,
} from '@/utils/dingtalkAuth'
import styles from './index.module.css'

export default function Login() {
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
  const [loginTab, setLoginTab] = useState('account')
  const [form] = Form.useForm()
  const ssoTriedRef = useRef(false)

  const redirectTo = searchParams.get('redirect') || '/dashboard'

  const loadCaptcha = () => {
    dispatch(fetchCaptcha())
  }

  useEffect(() => {
    loadCaptcha()
    getDingtalkConfig()
      .then((cfg) => {
        const enabled = Boolean(cfg?.enabled)
        setDingEnabled(enabled)
        if (enabled && isInDingTalk()) {
          setLoginTab('dingtalk')
        }
      })
      .catch(() => setDingEnabled(false))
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
    setSsoHint('正在通过钉钉身份登录…')
    try {
      const cfg = await getDingtalkConfig()
      const enabled = Boolean(cfg?.enabled)
      setDingEnabled(enabled)
      if (!enabled) {
        setSsoHint('钉钉免登未启用，请使用账号密码')
        setLoginTab('account')
        if (!silent) message.info('钉钉免登未启用，请使用账号密码')
        return
      }

      if (!isInDingTalk()) {
        setSsoHint('请在钉钉客户端内打开本应用以使用免登')
        if (!silent) message.warning('当前不在钉钉客户端内')
        return
      }

      const corpId = corpIdFromQuery(searchParams) || cfg.corpId
      const clientId = cfg.clientId
      if (!corpId || !clientId) {
        setSsoHint('钉钉配置不完整，请联系管理员')
        return
      }

      const authCode = await requestDingTalkAuthCode({ corpId, clientId })
      await finishSso(authCode)
    } catch (e) {
      const msg = e?.message || '钉钉免登失败'
      const noPerm = msg.includes('无权限')
      setSsoHint(noPerm ? '无权限，请联系管理员开通钉钉登录' : msg)
      if (!silent && !noPerm && !String(msg).includes('请求失败')) {
        message.error(msg)
      }
    } finally {
      setSsoLoading(false)
    }
  }

  useEffect(() => {
    if (!dingEnabled || token || ssoTriedRef.current) return
    if (loginTab !== 'dingtalk' || !isInDingTalk()) return
    ssoTriedRef.current = true
    tryDingTalkSso({ silent: true })
  }, [dingEnabled, loginTab, token])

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

  const accountForm = (
    <Form form={form} size="large" onFinish={onFinish} initialValues={{ username: 'admin' }}>
      <Form.Item name="username" rules={[{ required: true, message: '请输入用户名' }]}>
        <Input prefix={<UserOutlined />} placeholder="用户名" allowClear />
      </Form.Item>
      <Form.Item name="password" rules={[{ required: true, message: '请输入密码' }]}>
        <Input.Password prefix={<LockOutlined />} placeholder="密码" />
      </Form.Item>
      <Form.Item style={{ marginBottom: 24 }}>
        <div className={styles.captchaRow}>
          <Form.Item name="captcha" noStyle rules={[{ required: true, message: '请输入验证码' }]}>
            <Input prefix={<SafetyOutlined />} placeholder="验证码" />
          </Form.Item>
          <div className={styles.captchaImg} onClick={loadCaptcha} title="点击刷新">
            {captchaImg ? (
              <img src={captchaImg} alt="验证码" />
            ) : (
              <span className={styles.captchaTip}>点击获取</span>
            )}
          </div>
        </div>
      </Form.Item>
      <Form.Item>
        <Button type="primary" htmlType="submit" block loading={loading} className={styles.btn}>
          登 录
        </Button>
      </Form.Item>
    </Form>
  )

  const dingTalkPane = (
    <div className={styles.dingPane}>
      {(ssoLoading || ssoHint) && (
        <div className={styles.ssoHint} role="status">
          {ssoLoading ? '正在通过钉钉身份登录…' : ssoHint}
        </div>
      )}
      <Button
        type="primary"
        block
        size="large"
        loading={ssoLoading}
        disabled={ssoLoading}
        className={styles.btn}
        onClick={() => tryDingTalkSso({ silent: false })}
      >
        钉钉一键登录
      </Button>
      <p className={styles.dingTip}>
        {isInDingTalk()
          ? '将使用当前钉钉身份登录管理后台'
          : '请在钉钉工作台打开本应用后使用免登'}
      </p>
      <Button type="link" block onClick={() => setLoginTab('account')}>
        改用账号密码登录
      </Button>
    </div>
  )

  return (
    <div className={styles.page}>
      <div className={styles.overlay} />
      <Card className={styles.card} bordered={false}>
        <div className={styles.brand}>
          <img src={`${import.meta.env.BASE_URL}logo.png`} alt="logo" className={styles.mark} />
          <h1 className={styles.title}>{title}</h1>
          <p className={styles.sub}>管理后台登录</p>
        </div>
        {dingEnabled ? (
          <Tabs
            activeKey={loginTab}
            onChange={setLoginTab}
            centered
            className={styles.tabs}
            items={[
              { key: 'account', label: '账号登录', children: accountForm },
              { key: 'dingtalk', label: '钉钉免登录', children: dingTalkPane },
            ]}
          />
        ) : (
          accountForm
        )}
      </Card>
    </div>
  )
}
