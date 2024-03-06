<template>
	<view class="u-wrap">
		<view class="u-menu-wrap">
			<scroll-view scroll-y scroll-with-animation class="u-tab-view menu-scroll-view" :scroll-top="scrollTop">
				<view v-for="(item,index) in categoryList" :key="index" class="u-tab-item"
					:class="[current==index ? 'u-tab-item-active' : '']" :data-current="index"
					@tap.stop="clickCategory(index)">
					<text class="u-line-1">{{item.name}}</text>
				</view>
			</scroll-view>
			<z-paging ref="paging" v-model="projectList" safe-area-inset-bottom :fixed="false" @query="getProjectList">
				<u-row>
					<u-col :span="6" v-for="(project, index) in projectList" :key="index">
						<view class="gl-img" :class="{ odd: index % 2 === 0, even: index % 2 !== 0 }">
							<u-card @click="toDetail(project)" :head-border-bottom="false" :foot-border-top="false"
								padding="0" margin="0" :show-head="false" :border="false">
								<view class="" slot="body">
									<view class="u-body-item u-flex u-border-bottom u-col-between u-p-t-0">
										<u-image width="100%" mode="widthFix" :src="project.image"></u-image>
									</view>
								</view>
								<view class="margin-sm" slot="foot">
									<view class="gl-name t-ellipsis">{{project.name}}</view>
									<view class="gl-descript t-column-ellipsis">{{project.descript}}</view>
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
				scrollTop: 0, //tab标题的滚动条位置
				current: 0, // 预设当前项的值
				menuHeight: 0, // 左边菜单的高度
				menuItemHeight: 0, // 左边菜单item的高度
				categoryId: "",
				categoryList: [],
				projectList: [],
			}
		},
		onLoad() {
			this.getCategoryList(0)
		},
		methods: {
			getImg() {
				return Math.floor(Math.random() * 35);
			},
			// 点击左边的栏目切换
			async clickCategory(index) {
				if (index == this.current) return;
				this.current = index;
				// 如果为0，意味着尚未初始化
				if (this.menuHeight == 0 || this.menuItemHeight == 0) {
					await this.getElRect('menu-scroll-view', 'menuHeight');
					await this.getElRect('u-tab-item', 'menuItemHeight');
				}
				// 将菜单菜单活动item垂直居中
				this.scrollTop = index * this.menuItemHeight + this.menuItemHeight / 2 - this.menuHeight / 2;
				this.categoryId = this.categoryList[index].id
				this.$refs.paging.reload();
			},
			// 获取一个目标元素的高度
			getElRect(elClass, dataVal) {
				new Promise((resolve, reject) => {
					const query = uni.createSelectorQuery().in(this);
					query.select('.' + elClass).fields({
						size: true
					}, res => {
						// 如果节点尚未生成，res值为null，循环调用执行
						if (!res) {
							setTimeout(() => {
								this.getElRect(elClass);
							}, 10);
							return;
						}
						this[dataVal] = res.height;
					}).exec();
				})
			},
			// 查询分类列表
			getCategoryList(categoryId) {
				this.categoryList = []
				Api.getCategoryList({
					type: '1',
					pid: categoryId
				}).then(res => {
					this.categoryList = res.data
					this.categoryId = this.categoryList[0].id
				})
			},
			// 查询项目列表
			getProjectList(pageNum, pageSize) {
				Api.getProjectList({
					pageNum: pageNum,
					pageSize: pageSize,
					categoryId: this.categoryId,
					type: '1'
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

<style lang="scss" scoped>
	.t-ellipsis {
		overflow: hidden;
		text-overflow: ellipsis;
		white-space: nowrap;
	}

	.t-column-ellipsis {
		display: -webkit-box;
		-webkit-box-orient: vertical;
		-webkit-line-clamp: 2; //是几行就修改成数字几
		overflow: hidden;
	}

	.u-wrap {
		height: calc(100vh);
		/* #ifdef H5 */
		height: calc(100vh - var(--window-top));
		/* #endif */
		display: flex;
		flex-direction: column;
	}

	.u-search-box {
		padding: 18rpx 30rpx;
	}

	.u-menu-wrap {
		flex: 1;
		display: flex;
		overflow: hidden;
	}

	.u-search-inner {
		background-color: rgb(234, 234, 234);
		border-radius: 100rpx;
		display: flex;
		align-items: center;
		padding: 10rpx 16rpx;
	}

	.u-search-text {
		font-size: 26rpx;
		color: $u-tips-color;
		margin-left: 10rpx;
	}

	.u-tab-view {
		width: 200rpx;
		height: 100%;
	}

	.u-tab-item {
		height: 110rpx;
		background: #f6f6f6;
		box-sizing: border-box;
		display: flex;
		align-items: center;
		justify-content: center;
		font-size: 26rpx;
		color: #444;
		font-weight: 400;
		line-height: 1;
	}

	.u-tab-item-active {
		position: relative;
		color: #000;
		font-size: 30rpx;
		font-weight: 600;
		background: #fff;
	}

	.u-tab-item-active::before {
		content: "";
		position: absolute;
		border-left: 4px solid $u-type-primary;
		height: 32rpx;
		left: 0;
		top: 39rpx;
	}

	.u-tab-view {
		height: 100%;
	}

	.right-box {
		background-color: rgb(250, 250, 250);
	}

	.page-view {
		padding: 16rpx;
	}

	.class-item {
		margin-bottom: 30rpx;
		background-color: #fff;
		padding: 16rpx;
		border-radius: 8rpx;
	}

	.item-title {
		font-size: 26rpx;
		color: $u-main-color;
		font-weight: bold;
	}

	.item-menu-name {
		font-weight: normal;
		font-size: 24rpx;
		color: $u-main-color;
	}

	.item-container {
		display: flex;
		flex-wrap: wrap;
	}

	.thumb-box {
		width: 33.333333%;
		display: flex;
		align-items: center;
		justify-content: center;
		flex-direction: column;
		margin-top: 20rpx;
	}

	.item-menu-image {
		width: 120rpx;
		height: 120rpx;
	}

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
		font-size: 23rpx;
		color: #000;
		font-weight: bold;
		text-align: center;
	}

	.gl-descript {
		font-size: 20rpx;
		text-align: center;
	}

	.gl-price {
		padding-top: 10rpx;
		font-size: 30rpx;
		color: #ff0000;
		text-align: center;
		font-weight: 600;
	}
</style>