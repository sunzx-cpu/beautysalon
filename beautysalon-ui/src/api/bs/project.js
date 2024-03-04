import request from '@/utils/request'

// 查询项目列表
export function listProject(query) {
  return request({
    url: '/bs/project/list',
    method: 'get',
    params: query
  })
}

// 查询项目列表
export function getListProject(query) {
  return request({
    url: '/bs/project/getList',
    method: 'get',
    params: query
  })
}

// 查询项目详细
export function getProject(id) {
  return request({
    url: '/bs/project/' + id,
    method: 'get'
  })
}

// 新增项目
export function addProject(data) {
  return request({
    url: '/bs/project',
    method: 'post',
    data: data
  })
}

// 修改项目
export function updateProject(data) {
  return request({
    url: '/bs/project',
    method: 'put',
    data: data
  })
}

// 删除项目
export function delProject(id) {
  return request({
    url: '/bs/project/' + id,
    method: 'delete'
  })
}
