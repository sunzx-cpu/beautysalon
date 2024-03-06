<template>
	<view class="content">
		<u-swiper :list="images" mode="rect" height="350"></u-swiper>

		<uni-section title="项目分类" type="line" titleFontSize="16px"></uni-section>
		<u-grid :border="false" style="background-color: #fff;">
			<u-grid-item v-for="(category, index) in categoryList" :key="index" @click="clickCategory(category)">
				<u-image :showLoading="true" :src="category.cover" width="50px" height="50px"></u-image>
				<text class="grid-text">{{category.name}}</text>
			</u-grid-item>
		</u-grid>

		<uni-section title="预约项目" type="line" titleFontSize="16px"></uni-section>
		<view class="gl-body">
			<z-paging ref="paging" v-model="projectList" safe-area-inset-bottom :refresher-enabled="false" use-page-scroll @query="getProjectList">
				<u-row>
					<u-col :span="6" v-for="(project, index) in projectList" :key="index">
						<view class="gl-img" :class="{ odd: index % 2 === 0, even: index % 2 !== 0 }">
							<u-card @click="appointment(project)" :head-border-bottom="false" :foot-border-top="false"
								padding="0" margin="0" :show-head="false" :border="false">
								<view class="" slot="body">
									<view class="u-body-item u-flex u-border-bottom u-col-between u-p-t-0">
										<u-image width="100%" mode="widthFix" :src="project.image"></u-image>
									</view>
								</view>
								<view class="" slot="foot">
									<view class="gl-name">{{project.name}}</view>
									<view class="gl-descript">{{project.descript}}</view>
									<view class="gl-price">￥{{project.price}}</view>
								</view>
							</u-card>
						</view>
					</u-col>
				</u-row>
			</z-paging>
		</view>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				images: [
					'/static/images/banner/banner01.jpg',
					'/static/images/banner/banner02.jpg',
					'/static/images/banner/banner03.jpg'
				],
				categoryList: [],
				projectList: [],
			};
		},
		mounted() {
			this.getCategoryList()
		},
		methods: {
			// 查询分类列表
			getCategoryList() {
				Api.getCategoryList({
					type: '0',
					pid: 0
				}).then(res => {
					this.categoryList = res.data
					this.categoryList.forEach(item => {
						item.cover = getApp().globalData.config.baseUrl + item.cover
					})
				})
			},
			// 点击分类
			clickCategory(item) {
				uni.navigateTo({
					url: '/pages/project/index?categoryId=' + item.id
				})
			},
			// 查询项目列表
			getProjectList(pageNum, pageSize) {
				Api.getProjectList({
					pageNum: pageNum,
					pageSize: pageSize,
					type: '0'
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.image = getApp().globalData.config.baseUrl + item.image
					})
					this.$refs.paging.complete(list);
				})
			},
			// 预约
			appointment(item) {
				uni.navigateTo({
					url: '/pages/project/appointment?projectInfo=' + encodeURIComponent(JSON.stringify(item))
				})
			},
		}
	}
</script>

<style lang="scss">
	.gl-body {
		padding-bottom: 0;
		padding-bottom: constant(safe-area-inset-bottom);
		padding-bottom: env(safe-area-inset-bottom);
	}

	.gl-title {
		padding: 20rpx;
	}

	.odd {
		margin-left: 20rpx;
		margin-right: 5rpx;
		margin-top: 20rpx;
	}

	.even {
		margin-right: 20rpx;
		margin-left: 5rpx;
		margin-top: 20rpx;
	}

	.gl-name {
		font-size: 30rpx;
		color: #000;
		font-weight: bold;
		text-align: center;
	}

	.gl-descript {
		font-size: 28rpx;
		text-align: center;
	}

	.gl-price {
		padding-top: 10rpx;
		font-size: 30rpx;
		color: #ff0000;
		text-align: center;
		font-weight: bold;
	}
</style>