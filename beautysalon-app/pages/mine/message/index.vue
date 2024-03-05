<template>
	<view class="comment">
		<view class="title">
			<text>全部留言</text>
			<text class="count" v-if="messageList">({{ messageList.length  }})</text>
		</view>
		<view class="item" v-for="(item, index) in messageList" :key="index">
			<view class="avatar">
				<image :src="item.avatar"></image>
			</view>
			<view class="comment-info">
				<view class="nickname-like">
					<view class="nickname">{{ item.nickName }}</view>
				</view>
				<view class="comment-desc">
					{{ item.comment }}
				</view>
				<view class="date-reply">
					<view class="date">{{ item.createTime }}</view>
					<view class="reply" @click="messageClick(item)" v-if="$auth.hasRole('doctor')">回复TA</view>
				</view>
				<view class="reply-count" v-if="item.childrenList">
					<view class="comment-desc" v-for="(item1, index1) in item.childrenList" :key="index1">
						<view class="avatar">
							<image :src="item1.avatar"></image>
						</view>
						<view class="comment-info">
							<view class="nickname-like">
								<view class="nickname">{{ item1.nickName + '：' }}</view>
								<view>{{ item1.comment }}</view>
							</view>
							<view class="date-reply">
								<view class="date">{{ item1.createTime }}</view>
							</view>
						</view>
					</view>
					全部{{ item.childrenList.length }}条回复
				</view>
			</view>
		</view>
		<view v-if="messageList">
			<view class="no-comment" v-if="messageList.length === 0">暂无评论，快来抢占沙发吧~</view>
		</view>
		<van-dialog v-model="showMessage" title="回复" show-cancel-button @confirm="submitMessage">
			<van-field label-align="center" v-model="messageForm.comment" label="内容" type="textarea" maxlength="50"
				rows="2" autosize show-word-limit placeholder="请输入回复内容" />
		</van-dialog>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				messageList: [],
				showMessage: false,
				messageForm: {
					comment: '',
					doctorId: ''
				}
			}
		},
		onLoad() {
			this.getMessageList()
		},
		methods: {
			// 查询留言列表
			getMessageList() {
				Api.getMessageList().then(res => {
					this.messageList = res.data
					this.messageList.forEach(item => {
						item.avatar = getApp().globalData.config.baseUrl + item.avatar
						item.childrenList.forEach(item1 => {
							item1.avatar = getApp().globalData.config.baseUrl + item1.avatar
						})
					})
				})
			},
			// 评价
			messageClick(message) {
				this.showMessage = true
				this.messageForm.parentId = message.id
				this.messageForm.doctorId = message.doctorId
			},
			// 提交评价
			submitMessage() {
				Api.addMessage(this.messageForm).then(res => {
					this.$toast(res.msg);
					this.getMessageList()
				})
			}
		}
	}
</script>

<style scoped lang="scss">
	.detail {
		padding: 40rpx 32rpx;
		background: #fff;

		.title {
			font-size: 44rpx;
			color: #262626;
			line-height: 70rpx;
			font-weight: bold;
		}

		.info {
			margin-top: 32rpx;
			display: flex;
			flex-direction: row;
			justify-content: space-between;
			align-items: center;

			.source-date {
				.source {
					color: #666;
				}

				.date {
					color: #999;
					margin-left: 24rpx;
				}
			}

			.read {
				color: #999;
			}
		}

		.desc {
			margin-top: 56rpx;
			overflow: hidden;
			color: #262626;

			.wxParse {
				color: #262626;
			}
		}
	}

	.comment {
		padding: 20rpx 32rpx 0;
		background: #fff;

		.title {
			display: flex;
			align-items: center;
			font-size: 36rpx;
			color: #262626;
			font-weight: bold;
			border-bottom: 1rpx solid #eee;

			text {
				padding-bottom: 20rpx;
				line-height: normal;
			}

			.count {
				padding-bottom: 20rpx;
				font-size: 30rpx;
				color: #999;
				margin-left: 10rpx;
				line-height: normal;
			}
		}

		.item {
			display: flex;
			justify-content: space-between;
			padding: 30rpx 0 20rpx;
			border-bottom: 1rpx solid #eee;

			&:last-child {
				border-bottom: 0;
			}

			.avatar {
				flex-grow: 0;
				flex-shrink: 0;
				margin-right: 20rpx;

				image {
					width: 65rpx;
					height: 65rpx;
					border-radius: 50%;
				}
			}

			.comment-info {
				flex-grow: 1;
				flex-shrink: 1;

				.nickname-like {
					display: flex;
					justify-content: start;

					.nickname {
						font-size: 30rpx;
						color: #000;
						font-weight: bold;
					}

					.like {
						display: flex;
						align-items: center;

						image {
							width: 32rpx;
							height: 32rpx;
							margin-right: 14rpx;
						}

						.like-count {
							color: #999;
							font-size: 30rpx;
						}
					}
				}

				.comment-desc {
					display: flex;
					justify-content: space-between;
					color: #444;
					font-size: 28rpx;
					line-height: 1.6;
					margin-top: 15rpx;
				}

				.reply-count {
					background: #f2f2f2;
					padding: 8rpx 20rpx;
					font-size: 30rpx;
					color: #999;
					margin: 20rpx 0 24rpx;
				}

				.date-reply {
					display: flex;
					justify-content: space-between;
					align-items: center;

					.date {
						display: flex;
						align-items: center;
						color: #b4b4b4;
						font-size: 28rpx;
						margin-right: 20rpx;
						margin-top: 4rpx;
					}

					.reply {
						flex-grow: 0;
						flex-shrink: 0;
						font-size: 28rpx;
						color: #999;
					}
				}
			}
		}

		.no-comment {
			padding: 40rpx 0;
			color: #999;
			font-size: 30rpx;
		}
	}

	.comment-bar {
		position: fixed;
		bottom: 0;
		left: 0;
		width: 100%;
		height: 120rpx;
		background-color: #ffffff;
		box-shadow: 0 1px 1px 1px rgba(0, 0, 0, 0.3);
		display: flex;
		flex-direction: row;

		.input {
			flex-grow: 0;
			flex-shrink: 0;
			margin: 20rpx 10rpx 20rpx 20rpx;
			display: flex;
			align-items: center;
			background: #f2f2f2;
			width: 95%;
			border-radius: 40rpx;

			text {
				font-size: 32rpx;
				color: #aaa;
				margin-left: 38rpx;
			}
		}

		.operate {
			width: 100%;
			flex-grow: 1;
			flex-shrink: 1;
			display: flex;
			justify-content: space-around;
			align-items: center;
			margin-right: 10rpx;

			view,
			navigator {
				display: flex;
				justify-content: space-around;
				align-items: center;
				width: 25%;

				image {
					width: 45rpx;
					height: 45rpx;
				}
			}

			.info,
			.like {
				position: relative;

				.count {
					position: absolute;
					top: -15rpx;
					right: -4rpx;
					background-image: linear-gradient(140deg, #bee7e9 9%, #8cc7b5 75%);
					display: flex;
					align-items: center;
					border-radius: 50rpx;
					padding: 0 10rpx;
					font-size: 22rpx;
					color: #fff;
					height: 30rpx;
					line-height: 30rpx;
				}
			}

			.share {
				display: flex;
				justify-content: space-around;
				padding: 0;
				background: transparent;

				image {
					width: 45rpx;
					height: 45rpx;
					border: 0;
				}

				&:after {
					display: none;
				}
			}
		}
	}

	.float-empty {
		height: 120rpx;
		width: 100%;
		display: block;
		background: #fff;
	}

	.add-comment {
		position: fixed;
		bottom: 0;
		left: 0;
		width: 100%;
		background-color: #ffffff;
		z-index: 9999;

		.info {
			display: flex;
			flex-direction: row;
			padding: 20rpx 20rpx 20rpx 20rpx;

			.input {
				flex-grow: 1;
				flex-shrink: 1;
				display: flex;
				align-items: center;
				background: #f2f2f2;
				border-radius: 40rpx;
				padding: 20rpx 32rpx 20rpx;
				line-height: normal;

				textarea {
					//padding: 10rpx 0;
					width: 100%;
					font-size: 32rpx;
					line-height: 42rpx;
					background: #f2f2f2;
				}
			}

			.add {
				flex-grow: 0;
				flex-shrink: 0;
				width: 150rpx;
				display: flex;
				align-items: center;
				margin-left: 10rpx;
			}

			.cancel {
				position: absolute;
				right: 10rpx;
				top: 2rpx;

				/deep/.icon {
					font-size: 40rpx;
					color: #ccc;
				}
			}
		}
	}

	.h5-share {
		position: fixed;
		bottom: 0;
		left: 0;
		width: 100%;
		background-color: #ffffff;
		border-top: 1rpx solid #ddd;
		padding-top: 20rpx;
		padding-bottom: 20rpx;

		.title {
			font-size: 30rpx;
			text-align: center;
			height: 50rpx;
		}

		.share-icon {
			display: flex;
			flex-direction: row;
			justify-content: space-around;

			view {
				flex-grow: 0;
				flex-shrink: 0;
				text-align: center;

				image {
					margin-top: 35rpx;
					width: 80rpx;
					height: 80rpx;
				}

				text {
					display: block;
				}
			}
		}

		.share-btn {
			margin: 30rpx 30rpx 15rpx;
			border: 1rpx solid #8cc7b5;
			background: #8cc7b5;
			border-radius: 15rpx;
			font-size: 32rpx;
			text-align: center;
			padding: 12rpx 0;
			color: #fff;
		}
	}

	.share-maske {
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background: rgba(0, 0, 0, 0.6);
		z-index: 99999;

		.share-tip {
			position: absolute;
			top: 100rpx;
			left: 0;
			text-align: center;

			.share-tip-info {
				height: 240rpx;
			}

			.share-tip-btn {
				margin-top: 400rpx;
				height: 82rpx;
			}
		}

		.share-browser-tip {
			top: 300rpx;

			.share-tip-info {
				height: 240rpx;
			}

			.share-tip-btn {
				margin-top: 200rpx;
			}
		}
	}

	.declaration {
		margin: 50rpx 0;
		font-size: 34rpx;
		color: #999;
	}
</style>