<template>
	<view class="content">
		<van-swipe :autoplay="3000" :height="150">
			<van-swipe-item v-for="(image, index) in images" :key="index">
				<img v-lazy="image" style="width: 100%;height: 150px;" />
			</van-swipe-item>
		</van-swipe>

		<uni-section title="项目分类" type="line" titleFontSize="16px"></uni-section>
		<van-grid :column-num="3" :icon-size="35">
			<van-grid-item v-for="(category, index) in categoryList" :key="index" @click="clickCategory(category)">
				<template #icon>
					<img v-lazy="category.cover" style="width: 60px;height: 60px;" />
				</template>
				<template #text>
					<view>{{category.name}}</view>
				</template>
			</van-grid-item>
		</van-grid>

		<uni-section title="预约项目" type="line" titleFontSize="16px"></uni-section>
		<z-paging ref="paging" v-model="projectList" safe-area-inset-bottom use-page-scroll @query="getProjectList">
			<van-card :style="index === 0 ? 'margin-top: 0;' : ''" v-for="(project, index) in projectList" :key="index"
				lazy-load>
				<template #thumb>
					<image mode="widthFix" :src="project.image"></image>
				</template>
				<template #title>
					<view style="font-weight: bold;font-size: 16px;">{{project.name}}</view>
				</template>
				<template #desc>
					<view style="font-size: 14px;">{{project.descript}}</view>
				</template>
				<template #price>
					<view style="font-size: 16px;color: red;">￥{{project.price}}</view>
				</template>
				<template #footer>
					<van-button size="mini" type="primary" @click="appointment(project)">预约</van-button>
				</template>
			</van-card>
		</z-paging>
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

<style>
</style>