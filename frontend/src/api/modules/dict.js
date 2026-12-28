import request from '@/utils/request'

export const dictTypeApi = {
  list: (params) => request.get('/dicts/types', { params }),
  all: () => request.get('/dicts/types/all'),
  create: (data) => request.post('/dicts/types', data),
  update: (id, data) => request.put(`/dicts/types/${id}`, data),
  remove: (ids) => request.delete(`/dicts/types/${ids}`),
}

export const dictDataApi = {
  list: (params) => request.get('/dicts/data', { params }),
  byCode: (code) => request.get(`/dicts/data/by-code/${code}`),
  create: (data) => request.post('/dicts/data', data),
  update: (id, data) => request.put(`/dicts/data/${id}`, data),
  remove: (ids) => request.delete(`/dicts/data/${ids}`),
}
