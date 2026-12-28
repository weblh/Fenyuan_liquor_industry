import ddModule from 'dingtalk-jsapi'

/** CJS / ESM 兼容 */
const dd = ddModule?.default || ddModule

/** 是否在钉钉客户端内打开 */
export function isInDingTalk() {
  try {
    return Boolean(dd?.env?.platform && dd.env.platform !== 'notInDingTalk')
  } catch {
    return false
  }
}

/**
 * 从 URL 读取 corpId（钉钉首页常配置 ?corpId=$CORPID$）。
 */
export function corpIdFromQuery(searchParams) {
  if (!searchParams) return ''
  return (
    searchParams.get('corpId') ||
    searchParams.get('corpid') ||
    searchParams.get('CorpId') ||
    ''
  ).trim()
}

/**
 * 获取微应用免登授权码（5 分钟有效、一次性）。
 * @returns {Promise<string>} authCode
 */
export function requestDingTalkAuthCode({ corpId, clientId }) {
  if (!corpId || !clientId) {
    return Promise.reject(new Error('缺少 corpId 或 clientId'))
  }

  return new Promise((resolve, reject) => {
    let settled = false
    const finishOk = (res) => {
      if (settled) return
      settled = true
      const code = res?.code || res?.authCode
      if (!code) {
        reject(new Error('未返回钉钉授权码'))
        return
      }
      resolve(String(code))
    }
    const finishFail = (err) => {
      if (settled) return
      settled = true
      const msg =
        (typeof err === 'string' && err) ||
        err?.errorMessage ||
        err?.message ||
        err?.errorCode ||
        '获取钉钉授权码失败'
      reject(new Error(String(msg)))
    }

    const invoke = () => {
      const modern = typeof dd.requestAuthCode === 'function' ? dd.requestAuthCode.bind(dd) : null
      const legacy =
        dd.runtime?.permission?.requestAuthCode
          ? dd.runtime.permission.requestAuthCode.bind(dd.runtime.permission)
          : null
      const api = modern || legacy
      if (!api) {
        finishFail(new Error('当前环境不支持钉钉免登'))
        return
      }

      try {
        const ret = api({
          corpId,
          clientId,
          onSuccess: finishOk,
          onFail: finishFail,
        })
        if (ret && typeof ret.then === 'function') {
          ret.then(finishOk).catch(finishFail)
        }
      } catch (e) {
        finishFail(e)
      }
    }

    if (typeof dd.ready === 'function') {
      dd.ready(invoke)
    } else {
      invoke()
    }
  })
}
