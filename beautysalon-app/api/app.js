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

// 查询医师列表
export function getDoctorList(data) {
  return request({
    url: '/api/app/doctorList',
    method: 'get',
	data: data
  })
}

// 添加留言
export function addMessage(data) {
  return request({
    url: '/api/app/addMessage',
    method: 'post',
	data: data
  })
}

// 查询留言列表
export function getMessageList(data) {
  return request({
    url: '/api/app/messageList',
    method: 'get',
	data: data
  })
}

// 创建订单
export function createOrder(data, totalPrice) {
  return request({
    url: '/api/app/createOrder?totalPrice=' + totalPrice,
    method: 'post',
	data: data
  })
}

// 新增购物车
export function addCart(data) {
  return request({
    url: '/api/app/addCart',
    method: 'post',
	data: data
  })
}

// 删除购物车
export function deleteCart(ids) {
  return request({
    url: '/api/app/deleteCart/' + ids,
    method: 'delete'
  })
}

// 查询购物车列表
export function getCartList(data) {
  return request({
    url: '/api/app/cartList',
    method: 'get',
	data: data
  })
}

// 查询订单列表
export function getOrderList(data) {
  return request({
    url: '/api/app/orderList',
    method: 'get',
	data: data
  })
}