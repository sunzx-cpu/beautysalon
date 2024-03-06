<template>
	<view>
		<view class="cart_box" v-for="(it,i) in cart_list" :key="i">
			<u-checkbox-group placement="column">
				<u-checkbox v-model='it.checked' @change="checkboxChange(it)" :customStyle="{marginBottom: '8px'}"
					activeColor="red">
				</u-checkbox>
			</u-checkbox-group>
			<view class="cart_banner">
				<view>
					<u-image width="70px" height="70px" mode="widthFix" :src="it.image"></u-image>
				</view>
				<view class="cart_t">
					<view class="cart_name">{{it.name}}</view>
					<view class="cart_desc">{{it.descript}}</view>
					<view class="price_box">
						<label>￥{{it.price}}</label>
					</view>
				</view>
			</view>
		</view>

		<!-- 底部部分 -->
		<view class="foot_box">
			<view class="foot_view">
				<u-checkbox-group placement="column">
					<u-checkbox @change="allcheckboxChange" :customStyle="{marginBottom: '8px'}" v-model="allcheckbox"
						label='全选' activeColor="red">
					</u-checkbox>
				</u-checkbox-group>
				<view class="submitTo">
					<label>共计：{{total_price}}</label>
					<label @click="submit">去结算</label>
				</view>
			</view>
		</view>
	</view>
</template>
<script>
	export default {
		props: ['cart_list', 'total_price'],
		data() {
			return {
				// 是否全选
				allcheckbox: true,
				refresh: false,
			}
		},

		created() {
			this.countPrice()
		},
		methods: {
			checkboxChange(n) {
				console.log('change', n);
				n.checked = !n.checked
				// 计算总价
				this.countPrice()
			},
			valChange(e) {
				// console.log('当前值为: ' + e.value,this.cart_list)
				setTimeout(() => {
					this.countPrice()
				})
			},
			// 计算价格
			countPrice() {
				let pirce = 0
				for (var i = 0; i < this.cart_list.length; i++) {
					if (this.cart_list[i].checked == true) {
						console.log(this.cart_list[i])
						pirce += this.cart_list[i].price
					}
				}
				this.total_price = pirce
			},
			// 是否全选
			allcheckboxChange() {
				this.allcheckbox = !this.allcheckbox;
				console.log(this.allcheckbox)
				if (this.allcheckbox) {
					for (var i = 0; i < this.cart_list.length; i++) {
						this.cart_list[i].checked = true
					}
				} else {
					for (var i = 0; i < this.cart_list.length; i++) {
						this.cart_list[i].checked = false
					}

				}
				this.countPrice()
			},
			submit() {
				this.$emit("success", this.total_price)
			}
		}
	}
</script>
<style lang="scss">
	.cart_box {
		margin-left: 20rpx;
		margin-top: 20px;
		display: flex;
		align-items: center;
	}

	.cart_banner {
		display: flex;
		margin-bottom: 60rpx;

		.cart_img {
			margin-left: 20rpx;
		}

		.cart_t {
			margin-left: 20rpx;
			margin-right: 20rpx;

			.cart_name {
				overflow: hidden;
				text-overflow: ellipsis;
				font-weight: bold;
			}

			.cart_desc {
				display: -webkit-box;
				-webkit-box-orient: vertical;
				-webkit-line-clamp: 2; //是几行就修改成数字几
				overflow: hidden;
				color: #666;
				font-size: 14px;
			}

			.cart_in {
				display: flex;

				& span {
					color: red;
					// transform: scale(0.7);
					font-size: 12px;
					border: 1px solid red;
					padding: 5rpx 10rpx;
					margin-left: 10rpx;
				}

				& span:nth-child(1) {
					margin-left: 0;
				}
			}

			.price_box {
				margin-top: 10rpx;
				width: 100%;
				display: flex;
				align-items: center;

				& label:nth-child(1) {
					color: red;
				}
			}
		}

	}

	.foot_box {
		position: fixed;
		box-shadow: 0px 1px 4px 1px #E5E9F2;
		bottom: 0;
		width: 100%;
		height: 120rpx;
		background-color: #fff;

		// border: 1px solid red;
		.foot_view {
			width: 96%;
			margin-left: 2%;
			display: flex;
			align-items: center;
			justify-content: space-between;
			height: 120rpx;

			.submitTo {
				display: flex;
				align-items: center;

				& label:nth-child(1) {
					margin-right: 30rpx;
					color: red;
				}

				& label:nth-child(2) {
					background-color: red;
					color: #fff;
					padding: 16rpx 20rpx;
					border-radius: 10rpx;
					font-size: 14px;

				}
			}

		}
	}
</style>