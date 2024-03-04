import request from '@/utils/request'

// 查询分类列表
export function getCategoryList(data) {
  return request({
    url: '/api/app/categoryList',
    method: 'get',
	data: data
  })
}

// 查询项目列表
export function getProjectList(data) {
  return request({
    url: '/api/app/projectList',
    method: 'get',
	data: data
  })
}

// 查询排班列表
export function getScheduleList(data) {
  return request({
    url: '/api/app/scheduleList',
    method: 'get',
	data: data
  })
}

// 新增预约
export function addAppointment(data) {
  return request({
    url: '/api/app/addAppointment',
    method: 'post',
	data: data
  })
}

// 查询预约列表
export function getAppointmentList(data) {
  return request({
    url: '/api/app/appointmentList',
    method: 'get',
	data: data
  })
}

// 取消预约
export function cancelAppointment(data) {
  return request({
    url: '/api/app/cancelAppointment',
    method: 'post',
	data: data
  })
}

// 完成预约
export function completeAppointment(data) {
  return request({
    url: '/api/app/completeAppointment',
    method: 'post',
	data: data
  })
}

// 添加评价
export function addEvaluate(data) {
  return request({
    url: '/api/app/addEvaluate',
    method: 'post',
	data: data
  })
}