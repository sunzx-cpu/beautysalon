<template>
	<view>
		<van-tree-select :height="pageHeight" :items="categoryList" :main-active-index.sync="activeIndex"
			@click-nav="clickCategory">
			<template #content>
				<z-paging ref="paging" v-model="projectList" safe-area-inset-bottom :fixed="false"
					@query="getProjectList">
					<van-card :style="index === 0 ? 'margin-top: 0;' : ''" v-for="(project, index) in projectList"
						:key="index" :price="project.price" :desc="project.descript" :title="project.name" lazy-load
						@click="toDetail(project)">
						<template #thumb>
							<image mode="widthFix" :src="project.image"></image>
						</template>
						<template #price>
							<view style="font-size: 16px;color: red;">￥{{project.price}}</view>
						</template>
					</van-card>
				</z-paging>
			</template>
		</van-tree-select>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				activeIndex: 0,
				pageHeight: 0,
				categoryId: "",
				categoryList: [],
				projectList: [],
			}
		},
		onLoad(e) {
			this.getCategoryList(e.categoryId)
			// 获取当前窗口高度
			this.pageHeight = uni.getSystemInfoSync().windowHeight + 120;

			// 监听窗口大小的变化
			uni.onWindowResize((res) => {
				this.pageHeight = res.size.windowHeight + 120;
			});
		},
		methods: {
			// 查询分类列表
			getCategoryList(categoryId) {
				this.categoryList = []
				Api.getCategoryList({
					type: '1',
					pid: categoryId
				}).then(res => {
					res.data.forEach(item => {
						let params = {
							text: item.name,
							id: item.id
						}
						this.categoryList.push(params)
					})
					this.categoryId = this.categoryList[0].id
				})
			},
			clickCategory(index) {
				console.log(this.categoryList[index])
				this.categoryId = this.categoryList[index].id
				this.$refs.paging.reload();
			},
			// 查询项目列表
			getProjectList(pageNum, pageSize) {
				Api.getProjectList({
					pageNum: pageNum,
					pageSize: pageSize,
					categoryId: this.categoryId
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.image = getApp().globalData.config.baseUrl + item.image
					})
					this.$refs.paging.complete(list);
				})
			},
			// 详情
			toDetail(item) {
				uni.navigateTo({
					url: '/pages/online_shop/detail?projectInfo=' + encodeURIComponent(JSON.stringify(item))
				})
			},
		}
	}
</script>

<style>
</style>