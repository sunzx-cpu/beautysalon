<template>
	<view>
		<u-image width="100%" height="400px" :src="project.image"></u-image>
		<view>
			<uni-card margin="0">
				<view style="font-size: 16px;font-weight: bold;color: #000;">{{project.name}}</view>
				<view style="font-size: 14px;margin-top: 10px;">{{project.descript}}</view>
				<view style="font-size: 20px;color: red;margin-top: 10px;">￥{{project.price}}</view>
				<u-parse :html="project.detail"></u-parse>
			</uni-card>
		</view>
		<view class="navigation">
			<view class="left">
				<view class="item car" @click="toCartList">
					<u-badge class="car-num" :count="cartNums" type="error" :offset="[-3, -6]"></u-badge>
					<u-icon name="shopping-cart" :size="40" :color="$u.color['contentColor']"></u-icon>
					<view class="text u-line-1">购物车</view>
				</view>
			</view>
			<view class="right">
				<view class="cart btn u-line-1" @click="addCart">加入购物车</view>
				<view class="buy btn u-line-1" @click="buySubmit">立即购买</view>
			</view>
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
				payVisible: false,
				user: {},
				cartNums: 0
			}
		},
		onLoad(e) {
			this.project = JSON.parse(decodeURIComponent(e.projectInfo))
			this.getUser()
			this.getCartList()
		},
		methods: {
			getCartList(pageNum, pageSize) {
				Api.getCartList({
					pageNum: pageNum,
					pageSize: pageSize
				}).then(res => {
					this.cartNums = res.total
				})
			},
			addCart() {
				Api.addCart({
					goodsId: this.project.id,
					cartNum: 1
				}).then(res => {
					this.$modal.showToast(res.msg)
					this.getCartList()
				})
			},
			toCartList() {
				uni.navigateTo({
					url: '/pages/online_shop/cart'
				})
			},
			// 立即购买
			buySubmit() {
				this.payVisible = true;
			},
			successPayHandle: function() {
				this.cancelPayHandle()
				this.$modal.confirm('是否确认支付').then(() => {
					let orderForm = [{
						projectId: this.project.id,
						totalPrice: this.project.price,
					}]
					Api.createOrder(orderForm, this.project.price).then(res => {
						this.$modal.showToast(res.msg)
						this.getUser()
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

<style lang="scss">
	page {
		background-color: #fff;
	}

	.navigation {
		width: 100%;
		position: fixed;
		bottom: 0;
		bottom: constant(safe-area-inset-bottom);
		bottom: env(safe-area-inset-bottom);
		display: flex;
		margin-top: 100rpx;
		border: solid 2rpx #f2f2f2;
		background-color: #ffffff;
		padding: 16rpx 0;

		.left {
			display: flex;
			font-size: 20rpx;

			.item {
				margin: 0 30rpx;

				&.car {
					text-align: center;
					position: relative;

					.car-num {
						position: absolute;
						top: -10rpx;
						right: -10rpx;
					}
				}
			}
		}

		.right {
			display: flex;
			font-size: 28rpx;
			align-items: center;

			.btn {
				line-height: 66rpx;
				padding: 0 80rpx;
				border-radius: 36rpx;
				color: #ffffff;
			}

			.cart {
				background-color: #ed3f14;
				margin-right: 30rpx;
			}

			.buy {
				background-color: #ff7900;
			}
		}
	}
</style>