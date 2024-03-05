<template>
	<view class="content">
		<view class="me-head">
			<van-tabs v-model="tabActive" @click="changeTab">
				<van-tab v-for="(tab, index) in tabList" :title="tab.name" :key="index">
				</van-tab>
			</van-tabs>
		</view>
		<view class="me-center">
			<z-paging ref="paging" v-model="appointmentList" @query="getAppointmentList" safe-area-inset-bottom
				use-page-scroll>
				<view class="list-tab">
					<view class="item-ul" v-for="(item, index) in appointmentList" :key="index">
						<view class="item-li">
							<view class="item-top">
								<view>
									<text>订单编号：</text>
									<text>{{item.orderNo}}</text>
								</view>
								<view class="pay-type" :class="getStatusClass(item.status)">
									<text>{{tabList[item.status === '0' ? 0 : (item.status === '2' ? 1 : 2)].name}}</text>
								</view>
							</view>
							<van-divider style="margin: 0 !important;" />
							<view class="item-content">
								<view class="item-left">
									<img v-lazy="item.image" style="width: 70px;height: 70px;" />
								</view>
								<view class="item-right">
									<view class="item-right-v1">
										<text class="item-title">{{item.name}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text
											class="rate-text1">预约时间：{{item.workDate + ' ' + item.startTime + '-' + item.endTime}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">服务医师：{{item.doctorName}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">预约人：{{item.nickName}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">性别：{{item.sex === '0' ? '男' : '女'}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">年龄：{{item.age}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">肤质：{{skinTypeOptions.find(f => f.value === item.skin).text}}</text>
									</view>
									<view class="item-right-v2">
										<view class="v2-fh">￥<text class="v2-price">{{item.totalPrice}}</text></view>
										<view class="v2-num"> x 1</view>
									</view>
								</view>
							</view>

							<van-divider style="margin: 0 !important;" />
							<view class="item-btom" v-if="item.status == 0 && user.roles[0].roleKey === 'common'">
								<view @click="cancelClick(item.id)">
									<view class="item-btom-btn">取消</view>
								</view>
							</view>
							<view class="item-btom" v-if="item.status == 0 && user.roles[0].roleKey === 'doctor'">
								<view @click="completeClick(item.id)">
									<view class="item-btom-btn complete">完成</view>
								</view>
							</view>
							<view class="item-btom"
								v-if="item.status == 2 && user.roles[0].roleKey === 'common' && item.isEvaluate === '0'">
								<view class="item-btom-btn evaluate" @click="evaluateClick(item)">评价</view>
							</view>
						</view>
					</view>
				</view>
			</z-paging>
		</view>
		<van-dialog v-model="showEvaluate" title="评价" show-cancel-button @confirm="submitEvaluate">
			<van-field label-align="center" v-model="evaluateForm.comment" label="内容" type="textarea" maxlength="50"
				rows="2" autosize show-word-limit placeholder="请输入评价内容" />
			<van-field label-align="center" label="评分">
				<template #input>
					<van-rate v-model="evaluateForm.score" :size="25" color="#ffd21e" void-icon="star"
						void-color="#eee" />
				</template>
			</van-field>
		</van-dialog>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				user: {},
				tabActive: 0,
				appointmentList: [],
				tabList: [{
						name: '等待中'
					},
					{
						name: '已完成'
					},
					{
						name: '已取消'
					}
				],
				status: 0,
				showEvaluate: false,
				evaluateForm: {
					comment: '',
					score: 0,
					orderId: ''
				},
				skinTypeOptions: [],
			}
		},
		onLoad() {
			this.getInfo()
			this.getDicts("skin_type").then(response => {
				response.data.forEach(item => {
					let params = {
						value: item.dictValue,
						text: item.dictLabel
					}
					this.skinTypeOptions.push(params);
				})
			});
		},
		methods: {
			getInfo() {
				const app = this
				app.$store.dispatch('GetInfo').then(res => {
					app.user = res.user
					// console.log(app.user)
				})
			},
			changeTab(e) {
				this.status = e === 0 ? '0' : (e === 1 ? '2' : '3')
				this.$refs.paging.reload()
			},
			getAppointmentList(pageNum, pageSize) {
				Api.getAppointmentList({
					pageNum: pageNum,
					pageSize: pageSize,
					status: this.status,
					orderType: '0'
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.image = getApp().globalData.config.baseUrl + item.image
					})
					this.$refs.paging.complete(list);
				})
			},
			getStatusClass(status) {
				return {
					'status-0': status == 0,
					'status-1': status == 1,
					'status-2': status == 2,
					'status-3': status == 3,
					'status-4': status == 4,
					'status-5': status == 5,
				};
			},
			// 取消
			cancelClick(orderId) {
				this.$dialog.confirm({
					title: '是否取消预约',
				}).then(() => {
					Api.cancelAppointment({
						id: orderId
					}).then(res => {
						this.$toast(res.msg);
						this.$refs.paging.reload()
					})
				})
			},
			// 完成
			completeClick(orderId) {
				this.$dialog.confirm({
					title: '是否完成预约',
				}).then(() => {
					Api.completeAppointment({
						id: orderId
					}).then(res => {
						this.$toast(res.msg);
						this.$refs.paging.reload()
					})
				})
			},
			// 评价
			evaluateClick(order) {
				this.showEvaluate = true
				this.evaluateForm.orderId = order.id
				this.evaluateForm.projectId = order.projectId
			},
			// 提交评价
			submitEvaluate() {
				Api.addEvaluate(this.evaluateForm).then(res => {
					this.$toast(res.msg);
					this.$refs.paging.reload()
				})
			},
		}
	}
</script>

<style scoped lang="scss">
	page {
		text-align: center;
		background-color: #F7F8FA;
	}

	.content {
		display: flex;
		flex-direction: column;
		height: 100%;
	}

	.me-head {
		width: 100%;
		height: 80upx;
		padding-bottom: 20upx;
		position: fixed;
		z-index: 999;
	}

	.me-center {
		flex: 1;
		overflow-y: auto;
		width: 100%;
		margin-top: 100upx;

		.pullScrollView {
			display: flex;
			flex-direction: column;
		}

		.list-tab {
			width: 93%;
			margin: 0 auto;

			.item-ul {
				margin-bottom: 20upx;
			}

			.item-ul .item-li {
				background-color: #ffffff;
				border-radius: 15upx;
				box-shadow: 0 0upx 6upx 0upx rgba(0, 0, 150, .2);
			}

			.item-top {
				display: flex;
				justify-content: space-between;
				padding: 20rpx;
				font-size: 28rpx;

				.pay-type {
					font-weight: bold;
				}

				.status-0 {
					color: #ff5500;
				}

				.status-1 {
					color: #ffaa00;
				}

				.status-2 {
					color: #07BCAD;
				}

				.status-3 {
					color: #4891d9;
				}

				.status-4 {
					color: #07BCAD;
				}

				.status-5 {
					color: #55557f;
				}
			}

			.item-content {
				display: flex;
				justify-content: center;
				align-items: center;
				padding: 10upx 20upx;
			}

			.item-right {
				flex: 1;
				margin-left: 20upx;

				.item-right-v1 {
					width: 100%;
					padding: 8rpx 0;

					.item-title {
						font-weight: bold;
						display: -webkit-box;
					}
				}

				.induce {
					display: flex;
					align-items: center;

					.rate-text1 {
						font-size: 26rpx;
					}

					.rate-text2 {
						margin-left: 20rpx;
						font-size: 26rpx;
						color: #B9B9B9;
					}
				}

				.item-right-v2 {
					padding: 8rpx 0;
					display: flex;
					justify-content: space-between;
					color: #a3a3a3;
					font-size: 26upx;

					.v2-fh {
						color: #ff5500;
						font-size: 22upx;
					}

					.v2-price {
						color: #ff5500;
						font-weight: bold;
						font-size: 32upx;
					}

					.v2-num {
						font-size: 25upx;
					}
				}
			}

			.item-btom {
				display: flex;
				justify-content: flex-end;
				padding: 20rpx 10upx;
				font-size: 28upx;

				.item-btom-btn {
					padding: 6upx 40upx;
					border: 1px solid #d2d3d4;
					border-radius: 40upx;
					margin-right: 20upx;
					align-items: center;
				}

				.pay {
					background-color: #f486bc;
					border: 1px solid #f486bc;
					color: #ffffff;
				}

				.receive {
					background-color: #ff5500;
					border: 1px solid #ff5500;
					color: #ffffff;
				}

				.evaluate {
					background-color: #4891d9;
					border: 1px solid #4891d9;
					color: #ffffff;
				}

				.complete {
					background-color: #00aa00;
					border: 1px solid #00aa00;
					color: #ffffff;
				}
			}
		}
	}
</style>