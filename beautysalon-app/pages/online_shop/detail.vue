<template>
	<view>
		<van-swipe :autoplay="3000" :height="300">
			<van-swipe-item>
				<img v-lazy="project.image" style="width: 100%;height: 300px;" />
			</van-swipe-item>
		</van-swipe>
		<view>
			<uni-card margin="0">
				<view style="font-size: 16px;font-weight: bold;color: #000;">{{project.name}}</view>
				<view style="font-size: 14px;margin-top: 10px;">{{project.descript}}</view>
				<view style="font-size: 20px;color: red;margin-top: 10px;">￥{{project.price}}</view>
				<u-parse :content="project.detail"></u-parse>
			</uni-card>
		</view>
		<van-goods-action>
			<van-goods-action-icon icon="cart-o" text="购物车" :badge="cartNums" @click="toCartList" />
			<van-goods-action-button type="warning" text="加入购物车" @click="addCart" />
			<van-goods-action-button type="danger" text="立即购买" @click="buySubmit" />
		</van-goods-action>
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
					this.$toast(res.msg);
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
				this.$dialog.confirm({
					title: '是否确认支付',
				}).then(() => {
					let orderForm = [{
						projectId: this.project.id,
						totalPrice: this.project.price,
					}]
					Api.createOrder(orderForm, this.project.price).then(res => {
						this.$toast(res.msg);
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

<style>

</style>