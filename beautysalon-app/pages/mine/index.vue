<template>
	<view class="center">
		<view class="bg center">
			<view class="bg-radius"></view>
			<view class="logo">
				<image class="logo-img" :src="avatar === '' ? avatarUrl : avatar" @click="handleToAvatar"></image>
				<view class="logo-title">
					<view v-if="!name" @click="handleToLogin" class="uer-name">
						点击登录
					</view>
					<text v-if="name" @click="handleToInfo" class="uer-name">{{name}}</text>
				</view>
				<view class="count">
					<view class="count-item" v-for="(c,index) in count">
						<text class="count-item-num">{{c.num}}</text>
						<text class="count-item-text">{{c.text}}</text>
					</view>
				</view>
			</view>
		</view>
		<view class="bg-gray center">
			<view class="center-list margin-top">
				<view class="center-list-item border-bottom" @click="handleToAppointment">
					<text class="list-icon color-1"><u-icon name="calendar"></u-icon></text>
					<text class="list-text">我的预约</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
				<view class="center-list-item border-bottom" @click="handleToOrder">
					<text class="list-icon color-2"><u-icon name="order"></u-icon></text>
					<text class="list-text">我的订单</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
				<view class="center-list-item border-bottom" @click="handleToInfo">
					<text class="list-icon color-3"><u-icon name="account"></u-icon></text>
					<text class="list-text">个人信息</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
				<view class="center-list-item" @click="handleToMessage">
					<text class="list-icon color-4"><u-icon name="chat"></u-icon></text>
					<text class="list-text">我的留言</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
			</view>
			<view class="center-list">
				<view class="center-list-item border-bottom" @click="handleToEditInfo">
					<text class="list-icon color-1"><u-icon name="edit-pen"></u-icon></text>
					<text class="list-text">编辑资料</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
				<view class="center-list-item" @click="handleToSetting">
					<text class="list-icon color-2"><u-icon name="setting"></u-icon></text>
					<text class="list-text">应用设置</text>
					<text class="navigat-arrow"><u-icon name="arrow-right"></u-icon></text>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
	import storage from '@/utils/storage'
	import {
		getUserProfile
	} from "@/api/system/user"

	export default {
		data() {
			return {
				name: this.$store.state.user.name,
				version: getApp().globalData.config.appInfo.version,
				avatarUrl: "/static/images/profile.jpg",
				user: {},
				count: [{
						num: 0,
						text: '余额'
					},
					{
						num: '',
						text: '昵称'
					},
					{
						num: '',
						text: '性别'
					},
					{
						num: '',
						text: '年龄'
					},
					{
						num: '',
						text: '肤质'
					}
				],
			}
		},
		onLoad() {
			this.getUser()
		},
		computed: {
			avatar() {
				return this.$store.state.user.avatar
			},
			windowHeight() {
				return uni.getSystemInfoSync().windowHeight - 50
			}
		},
		methods: {
			handleToAvatar() {
				this.$tab.navigateTo('/pages/mine/avatar/index')
			},
			handleToOrder() {
				this.$tab.navigateTo('/pages/mine/order/index')
			},
			handleToAppointment() {
				this.$tab.navigateTo('/pages/mine/appointment/index')
			},
			handleToInfo() {
				this.$tab.navigateTo('/pages/mine/info/index')
			},
			handleToMessage() {
				this.$tab.navigateTo('/pages/mine/message/index')
			},
			handleToEditInfo() {
				this.$tab.navigateTo('/pages/mine/info/edit')
			},
			handleToSetting() {
				this.$tab.navigateTo('/pages/mine/setting/index')
			},
			handleToLogin() {
				this.$tab.reLaunch('/pages/login')
			},
			getUser() {
				getUserProfile().then(response => {
					this.user = response.data
					this.count[0].num = this.user.balance
					this.count[1].num = this.user.nickName
					this.getDictData('sys_user_sex').then(res => {
						this.count[2].num = res.data.find(f => f.dictValue === this.user.sex).dictLabel
					})
					this.count[3].num = this.user.age
					this.getDictData('skin_type').then(res => {
						this.count[4].num = res.data.find(f => f.dictValue === this.user.skin).dictLabel
					})
				})
			},
			getDictData(type) {
				return new Promise((resolve, reject) => {
					this.getDicts(type).then(res => {
						resolve(res)
					});
				}).catch(error => {
					reject(error)
				})
			}
		}
	}
</script>

<style>
	@font-face {
		font-family: texticons;
		font-weight: normal;
		font-style: normal;
		src: url('https://at.alicdn.com/t/c/font_4218190_6debofuo8gh.ttf?t=1701960489041') format('truetype');
	}

	page,
	view {
		display: flex;
	}

	page {
		background-color: #cd3b33;
	}

	.center {
		flex-direction: column;
	}
</style>
<style lang="scss" scoped>
	$head-color: #fff;
	$white-color: #fff;
	$main-color: #333;
	$radius: 0rpx;
	$border-color: #efefef;
	$color-1: #007aff;
	$color-2: #4cd964;
	$color-3: #f0ad4e;
	$color-4: #dd524d;
	$list-item-height: 100rpx;
	$list-margin: 20rpx;
	$width: calc(100vw - 0rpx);
	$head-height: 550rpx;
	$head-width: 120vw;
	$margin-left: -60vw;

	.bg {
		width: 100vw;
		height: 435rpx;
		overflow: hidden;
		position: relative;
		box-sizing: border-box;
		background-color: $color-4;

		.bg-radius {
			background-color: $head-color;
			border-top-left-radius: 50%;
			border-top-right-radius: 50%;
			width: $head-width;
			height: $head-height;
			box-sizing: border-box;
			position: absolute;
			left: 50%;
			margin-left: $margin-left;
			top: 150rpx;
			z-index: 8;
		}

		.logo {
			background-color: transparent;
			border-top-left-radius: 50%;
			border-top-right-radius: 50%;
			width: 100vw;
			box-sizing: border-box;
			flex-direction: column;
			align-items: center;
			position: absolute;
			left: 0;
			top: 70rpx;
			z-index: 9;

			.logo-img {
				width: 140rpx;
				height: 140rpx;
				border-radius: 50%;
				border: solid 10rpx #efefef;
			}

			.logo-title {
				height: 150rpx;
				flex: 1;
				align-items: center;
				justify-content: space-between;
				flex-direction: row;

				.uer-name {
					height: 60rpx;
					line-height: 60rpx;
					font-size: 34rpx;
					color: #333;
				}
			}

			.count {
				margin: 30rpx auto 0rpx;
				width: $width;

				.count-item {
					flex-direction: column;
					flex: 1;
					text-align: center;

					.count-item-num {
						color: $main-color;
						font-size: 36rpx;
						font-weight: 500;
					}

					.count-item-text {
						color: $main-color;
						font-size: 28rpx;
						font-weight: 400;
						margin-top: 10rpx;
					}
				}
			}
		}
	}

	.center-list {
		background-color: #FFFFFF;
		margin: 0 auto $list-margin;
		width: $width;
		flex-direction: column;
		border-radius: $radius;

		.center-list-item {
			height: $list-item-height;
			width: 100%;
			box-sizing: border-box;
			flex-direction: row;
			padding: 0rpx 20rpx;

			.list-icon {
				width: 40rpx;
				height: $list-item-height;
				line-height: $list-item-height;
				font-size: 45rpx;
				color: #4cd964;
				text-align: center;
				font-family: texticons;
				margin-right: 20rpx;
			}

			.color-1 {
				color: $color-1;
			}

			.color-2 {
				color: $color-2;
			}

			.color-3 {
				color: $color-3;
			}

			.color-4 {
				color: $color-4;
			}

			.list-text {
				height: $list-item-height;
				line-height: $list-item-height;
				font-size: 32rpx;
				color: #555;
				flex: 1;
				text-align: left;
			}

			.navigat-arrow {
				height: $list-item-height;
				line-height: $list-item-height;
				width: 40rpx;
				font-size: 30rpx;
				color: #999;
				text-align: right;
				font-family: texticons;
			}
		}

		.border-bottom {
			border-bottom-width: 1rpx;
			border-color: $border-color;
			border-bottom-style: solid;
		}
	}

	.center-nav {
		background-color: #FFFFFF;
		padding-top: 1rpx;
		margin: 20rpx auto $list-margin;
		width: $width;
		flex-direction: column;
		border-radius: $radius;

		.center-nav-title {
			padding: 25rpx 30rpx;
			font-size: 34rpx;
			color: #333;
			font-weight: 400;
			border-bottom: solid 1rpx $border-color;
		}

		.center-nav-content {
			height: 180rpx;
			display: flex;
			align-items: center;

			.center-nav-item {
				flex-direction: column;
				flex: 1;
				text-align: center;

				.center-nav-item-icon {
					color: #333;
					font-size: 48rpx;
					font-weight: 500;
					font-family: texticons;
				}

				.center-nav-item-text {
					color: #666;
					font-size: 30rpx;
					font-weight: 400;
					margin-top: 15rpx;
				}
			}
		}
	}

	.margin-top {
		margin-top: 20rpx;
		min-height: 230rpx;
	}

	.bg-gray {
		background: #f4f4f4;
		height: calc(100vh - 435rpx);
	}
</style>