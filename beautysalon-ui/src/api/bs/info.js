import request from '@/utils/request'

// 查询订单详情列表
export function listInfo(query) {
  return request({
    url: '/bs/info/list',
    method: 'get',
    params: query
  })
}

// 查询订单详情详细
export function getInfo(id) {
  return request({
    url: '/bs/info/' + id,
    method: 'get'
  })
}

// 新增订单详情
export function addInfo(data) {
  return request({
    url: '/bs/info',
    method: 'post',
    data: data
  })
}

// 修改订单详情
export function updateInfo(data) {
  return request({
    url: '/bs/info',
    method: 'put',
    data: data
  })
}

// 删除订单详情
export function delInfo(id) {
  return request({
    url: '/bs/info/' + id,
    method: 'delete'
  })
}
