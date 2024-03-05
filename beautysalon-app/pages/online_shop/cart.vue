<template>
	<view>
		<z-paging ref="paging" v-model="cartList" safe-area-inset-bottom @query="getCartList">
			<van-card v-for="(cart, index) in cartList" :key="index" :price="cart.price" :desc="cart.descript"
				:title="cart.name" num="1" lazy-load>
				<template #thumb>
					<image mode="widthFix" :src="cart.image"></image>
				</template>
				<template #price>
					<view style="font-size: 16px;color: red;">￥{{cart.price}}</view>
				</template>
			</van-card>
		</z-paging>

		<van-submit-bar :price="totalPrice * 100" button-text="结算" @submit="buySubmit">
		</van-submit-bar>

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
					const list = res.rows
					list.forEach(item => {
						item.image = getApp().globalData.config.baseUrl + item.image
						this.totalPrice = this.totalPrice + item.price
					})
					this.$refs.paging.complete(list);
				})
			},
			selectCart(e) {
				console.log(e)
			},
			// 立即购买
			buySubmit() {
				this.payVisible = true;
			},
			successPayHandle: function() {
				this.cancelPayHandle()
				this.$dialog.confirm({
					title: '是否确认支付',
				}).then(() => {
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
						this.$toast(res.msg);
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

<style>

</style>