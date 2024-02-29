import request from '@/utils/request'

// 查询评价列表
export function listAppraise(query) {
  return request({
    url: '/bs/appraise/list',
    method: 'get',
    params: query
  })
}

// 查询评价详细
export function getAppraise(id) {
  return request({
    url: '/bs/appraise/' + id,
    method: 'get'
  })
}

// 新增评价
export function addAppraise(data) {
  return request({
    url: '/bs/appraise',
    method: 'post',
    data: data
  })
}

// 修改评价
export function updateAppraise(data) {
  return request({
    url: '/bs/appraise',
    method: 'put',
    data: data
  })
}

// 删除评价
export function delAppraise(id) {
  return request({
    url: '/bs/appraise/' + id,
    method: 'delete'
  })
}
