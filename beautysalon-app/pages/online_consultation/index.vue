<template>
	<view class="content">
		<view class="margin">
			<u-search v-model="searchVal" shape="round" :clearabled="true" placeholder="请输入搜索关键词" :show-action="true"
				action-text="搜索" :animation="true" @search="onSearch" @custom="onSearch">
			</u-search>
		</view>
		<view class="me-center">
			<z-paging ref="paging" v-model="doctorList" @query="getDoctorList" safe-area-inset-bottom use-page-scroll>
				<view class="list-tab">
					<view class="item-ul" v-for="(doctor, index) in doctorList" :key="index">
						<view class="item-li">
							<view class="item-content">
								<view class="item-left">
									<u-image width="70px" height="70px" mode="widthFix" :src="doctor.avatar"></u-image>
								</view>
								<view class="item-right">
									<view class="item-right-v1">
										<text class="item-title">{{doctor.nickName}}</text>
									</view>
									<view class="item-right-v1">
										<text class="rate-text2">{{doctor.remark}}</text>
									</view>
									<view class="item-right-v1 induce">
										<text class="rate-text1">
											<view>评分：
												<u-rate disabled v-model="doctor.score" active-color="#ffd21e"
													inactive-color="#eee" gutter="20"></u-rate>
												<u-button class="margin-left" size="mini" type="primary"
													@click="messageClick(doctor)"
													v-if="$auth.hasRole('common')">留言</u-button>
											</view>
										</text>
									</view>
								</view>
							</view>
						</view>
					</view>
				</view>
			</z-paging>
		</view>
		<u-modal v-model="showMessage" title="留言" show-cancel-button @confirm="submitMessage">
			<view class="slot-content">
				<u-field v-model="messageForm.comment" label="内容" placeholder="请输入留言内容" type="textarea">
				</u-field>
			</view>
		</u-modal>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				searchVal: "",
				doctorList: [],
				showMessage: false,
				messageForm: {
					comment: '',
					doctorId: ''
				}
			}
		},
		methods: {
			// 查询医师列表
			getDoctorList(pageNum, pageSize) {
				Api.getDoctorList({
					pageNum: pageNum,
					pageSize: pageSize,
					remark: this.searchVal
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.avatar = getApp().globalData.config.baseUrl + item.avatar
					})
					this.$refs.paging.complete(list);
				})
			},
			onSearch() {
				this.$refs.paging.reload()
			},
			// 评价
			messageClick(doctor) {
				this.showMessage = true
				this.messageForm.doctorId = doctor.userId
			},
			// 提交评价
			submitMessage() {
				Api.addMessage(this.messageForm).then(res => {
					this.$modal.showToast(res.msg)
					this.$refs.paging.reload()
				})
			}
		}
	}
</script>

<style lang="scss">
	page {
		display: flex;
		flex-direction: column;
		box-sizing: border-box;
		background-color: #fff;
		min-height: 100%;
		height: auto;
	}

	.content {
		display: flex;
		flex-direction: column;
		height: 100%;
	}

	.me-head {
		width: 100%;
		height: 80upx;
		position: fixed;
		z-index: 999;
	}

	.me-center {
		flex: 1;
		overflow-y: auto;
		width: 100%;

		.pullScrollView {
			display: flex;
			flex-direction: column;
		}

		.list-tab {
			width: 93%;
			margin: 20rpx auto auto auto;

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