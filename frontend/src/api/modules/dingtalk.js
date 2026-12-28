import request from '@/utils/request'

export function getDingtalkContacts(params) {
  return request.get('/dingtalk/contacts', { params })
}

export function syncDingtalkContacts() {
  return request.post('/dingtalk/contacts/sync')
}

export function authorizeDingtalkContact(id, data) {
  return request.put(`/dingtalk/contacts/${id}/authorize`, data)
}

export function batchAuthorizeDingtalkContacts(data) {
  return request.put('/dingtalk/contacts/batch-authorize', data)
}
