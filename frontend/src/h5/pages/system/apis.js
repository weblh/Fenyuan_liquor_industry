import {
  getUserList, getUserDetail, addUser, updateUser, deleteUsers,
} from '@/api/modules/user'
import {
  getRoleList, getRoleDetail, addRole, updateRole, deleteRoles,
} from '@/api/modules/role'
import {
  getDeptList, getDeptDetail, addDept, updateDept, deleteDepts,
} from '@/api/modules/dept'
import {
  getMenuList, getMenuDetail, addMenu, updateMenu, deleteMenus,
} from '@/api/modules/menu'
import { dictTypeApi, dictDataApi } from '@/api/modules/dict'
import { getConfigList, updateConfig } from '@/api/modules/config'

export const h5UserApi = {
  list: getUserList,
  detail: getUserDetail,
  create: addUser,
  update: updateUser,
  remove: deleteUsers,
}

export const h5RoleApi = {
  list: getRoleList,
  detail: getRoleDetail,
  create: addRole,
  update: updateRole,
  remove: deleteRoles,
}

export const h5DeptApi = {
  list: getDeptList,
  detail: getDeptDetail,
  create: addDept,
  update: updateDept,
  remove: deleteDepts,
}

export const h5MenuApi = {
  list: getMenuList,
  detail: getMenuDetail,
  create: addMenu,
  update: updateMenu,
  remove: deleteMenus,
}

export const h5DictTypeApi = {
  list: dictTypeApi.list,
  detail: async (id) => {
    const res = await dictTypeApi.list({ current: 1, size: 200 })
    const list = res?.records || res?.list || []
    return list.find((x) => String(x.id) === String(id))
  },
  create: dictTypeApi.create,
  update: dictTypeApi.update,
  remove: dictTypeApi.remove,
}

export const h5DictDataApi = {
  list: dictDataApi.list,
  detail: async (id) => {
    const res = await dictDataApi.list({ current: 1, size: 200 })
    const list = res?.records || res?.list || []
    return list.find((x) => String(x.id) === String(id))
  },
  create: dictDataApi.create,
  update: dictDataApi.update,
  remove: dictDataApi.remove,
}

export const h5ConfigApi = {
  list: getConfigList,
  detail: async (id) => {
    const res = await getConfigList({ current: 1, size: 200 })
    const list = res?.records || res?.list || []
    return list.find((x) => String(x.id) === String(id))
  },
  create: async () => {
    throw new Error('参数配置请使用编辑')
  },
  update: updateConfig,
  remove: async () => {
    throw new Error('参数配置不支持删除')
  },
}
