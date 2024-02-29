import request from '@/utils/request'

// 查询预约列表
export function listAppointment(query) {
  return request({
    url: '/bs/appointment/list',
    method: 'get',
    params: query
  })
}

// 查询预约详细
export function getAppointment(id) {
  return request({
    url: '/bs/appointment/' + id,
    method: 'get'
  })
}

// 新增预约
export function addAppointment(data) {
  return request({
    url: '/bs/appointment',
    method: 'post',
    data: data
  })
}

// 修改预约
export function updateAppointment(data) {
  return request({
    url: '/bs/appointment',
    method: 'put',
    data: data
  })
}

// 删除预约
export function delAppointment(id) {
  return request({
    url: '/bs/appointment/' + id,
    method: 'delete'
  })
}
