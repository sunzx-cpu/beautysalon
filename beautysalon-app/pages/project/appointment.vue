<template>
	<view class="content">
		<van-swipe :autoplay="3000" :height="200">
			<van-swipe-item>
				<img v-lazy="project.image" style="width: 100%;height: 200px;" />
			</van-swipe-item>
		</van-swipe>
		<view>
			<uni-card margin="0">
				<view style="font-size: 16px;font-weight: bold;color: #000;">{{project.name}}</view>
				<view style="font-size: 14px;margin-top: 10px;">{{project.descript}}</view>
				<view style="font-size: 20px;color: red;margin-top: 10px;margin-bottom: 10px;">￥{{project.price}}</view>
				<u-parse :content="project.detail" ></u-parse>
			</uni-card>
			<pretty-times ref="prettyTimes" @change="appointSubmit" :timeInterval="1" :dateArr="dateArr"
				:timeArr="timeArr" :scheduleList="scheduleList" @selectDate="selectDate"></pretty-times>
		</view>
		<cc-payDialog :money="project.price" :show="payVisible" @cancel="cancelPayHandle" @success="successPayHandle"
			:balance="user.balance"></cc-payDialog>
	</view>
</template>

<script>
	import * as Api from "@/api/app"
	import {
		getUserProfile
	} from "@/api/system/user"

	export default {
		data() {
			return {
				project: {},
				scheduleList: [],
				dateArr: [],
				timeArr: [],
				payVisible: false,
				user: {},
				scheduleId: null
			}
		},
		onLoad(e) {
			this.project = JSON.parse(decodeURIComponent(e.projectInfo))
			this.getScheduleList()
			this.getUser()
		},
		methods: {
			// 查询排班列表
			getScheduleList() {
				Api.getScheduleList({
					projectId: this.project.id
				}).then(res => {
					this.dateArr = res.data.dateArr
					this.timeArr = res.data.scheduleList[this.dateArr[0]]
					this.scheduleList = res.data.scheduleList
				})
			},
			selectDate(date) {
				this.timeArr = this.scheduleList[date]
			},
			// 预约提交
			appointSubmit(schedule) {
				if (!schedule.id) {
					this.$toast("请选择预约时段");
					return
				}
				this.scheduleId = schedule.id
				this.payVisible = true;
			},
			successPayHandle: function() {
				this.cancelPayHandle()
				this.$dialog.confirm({
					title: '是否确认支付',
				}).then(() => {
					Api.addAppointment({
						scheduleId: this.scheduleId,
						projectId: this.project.id,
						totalPrice: this.project.price,
					}).then(res => {
						this.$toast(res.msg);
						this.getScheduleList()
						this.getUser()
						this.$refs.prettyTimes.initOnload()
					})
				})
			},
			getUser() {
				getUserProfile().then(response => {
					this.user = response.data
				})
			},
			cancelPayHandle: function() {
				this.payVisible = false;
			},
		}
	}
</script>

<style lang="scss" scoped>
	.content {

		display: flex;
		flex-direction: column;
	}
</style>