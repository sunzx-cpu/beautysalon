<template>
	<view class="me-center">
		<z-paging ref="paging" v-model="cartList" safe-area-inset-bottom @query="getCartList">
			<rv-cart :cart_list="cartList" @success="buySubmit" :total_price="totalPrice"></rv-cart>
		</z-paging>
		<cc-payDialog :money="totalPrice" :show="payVisible" @cancel="cancelPayHandle" @success="successPayHandle"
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
				cartList: [],
				payVisible: false,
				user: {},
				totalPrice: 0
			}
		},
		onLoad(e) {
			this.getUser()
		},
		methods: {
			getCartList(pageNum, pageSize) {
				Api.getCartList({
					pageNum: pageNum,
					pageSize: pageSize
				}).then(res => {
					this.totalPrice = 0
					const list = res.rows
					list.forEach(item => {
						item.image = getApp().globalData.config.baseUrl + item.image
						this.totalPrice = this.totalPrice + item.price
						item.checked = true
					})
					this.$refs.paging.complete(list);
				})
			},
			selectCart(e) {
				console.log(e)
			},
			// 立即购买
			buySubmit(total_price) {
				this.totalPrice = total_price
				if (this.totalPrice === 0) {
					this.$modal.showToast("没有可结算的商品")
					return
				}
				this.payVisible = true;
			},
			successPayHandle: function() {
				this.cancelPayHandle()
				this.$modal.confirm('是否确认支付').then(() => {
					let orders = []
					this.cartList.forEach(item => {
						let orderForm = {
							projectId: item.goodsId,
							totalPrice: item.price,
							cartId: item.id
						}
						orders.push(orderForm)
					})
					Api.createOrder(orders, this.totalPrice).then(res => {
						this.$modal.showToast(res.msg)
						this.getUser()
						this.totalPrice = 0
						this.$refs.paging.reload()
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
						font-size: 28rpx;
						color: #ee0000 !important;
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