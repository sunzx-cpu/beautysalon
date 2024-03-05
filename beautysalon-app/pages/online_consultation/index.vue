<template>
	<view class="work-container">
		<van-search v-model="searchVal" show-action placeholder="请输入搜索关键词" @search="onSearch">
			<template #action>
				<div @click="onSearch">搜索</div>
			</template>
		</van-search>
		<z-paging ref="paging" v-model="doctorList" safe-area-inset-bottom use-page-scroll @query="getDoctorList">
			<van-card :style="index === 0 ? 'margin-top: 0;' : ''" v-for="(doctor, index) in doctorList" :key="index"
				lazy-load>
				<template #thumb>
					<image mode="widthFix" :src="doctor.avatar"></image>
				</template>
				<template #title>
					<view style="font-weight: bold;font-size: 16px;">{{doctor.nickName}}</view>
				</template>
				<template #desc>
					<view style="font-size: 14px;">{{doctor.remark}}</view>
				</template>
				<template #price>
					<view>评分：
						<van-rate v-model="doctor.score" :size="25" color="#ffd21e" void-icon="star"
							void-color="#eee" />
					</view>
				</template>
				<template #footer>
					<van-button size="mini" type="primary" @click="messageClick(doctor)" v-if="$auth.hasRole('common')">留言</van-button>
				</template>
			</van-card>
		</z-paging>
		<van-dialog v-model="showMessage" title="留言" show-cancel-button @confirm="submitMessage">
			<van-field label-align="center" v-model="messageForm.comment" label="内容" type="textarea" maxlength="50"
				rows="2" autosize show-word-limit placeholder="请输入留言内容" />
		</van-dialog>
	</view>
</template>

<script>
	import * as Api from "@/api/app"

	export default {
		data() {
			return {
				searchVal: "",
				doctorList: [],
				showMessage: false,
				messageForm: {
					comment: '',
					doctorId: ''
				}
			}
		},
		methods: {
			// 查询医师列表
			getDoctorList(pageNum, pageSize) {
				Api.getDoctorList({
					pageNum: pageNum,
					pageSize: pageSize,
					remark: this.searchVal
				}).then(res => {
					const list = res.rows
					list.forEach(item => {
						item.avatar = getApp().globalData.config.baseUrl + item.avatar
					})
					this.$refs.paging.complete(list);
				})
			},
			onSearch() {
				this.$refs.paging.reload()
			},
			// 评价
			messageClick(doctor) {
				this.showMessage = true
				this.messageForm.doctorId = doctor.userId
			},
			// 提交评价
			submitMessage() {
				Api.addMessage(this.messageForm).then(res => {
					this.$toast(res.msg);
					this.$refs.paging.reload()
				})
			}
		}
	}
</script>

<style lang="scss">
	/* #ifndef APP-NVUE */
	page {
		display: flex;
		flex-direction: column;
		box-sizing: border-box;
		background-color: #fff;
		min-height: 100%;
		height: auto;
	}

	view {
		font-size: 14px;
		line-height: inherit;
	}

	/* #endif */

	.text {
		text-align: center;
		font-size: 26rpx;
		margin-top: 10rpx;
	}

	.grid-item-box {
		flex: 1;
		/* #ifndef APP-NVUE */
		display: flex;
		/* #endif */
		flex-direction: column;
		align-items: center;
		justify-content: center;
		padding: 15px 0;
	}

	.uni-margin-wrap {
		width: 690rpx;
		width: 100%;
		;
	}

	.swiper {
		height: 300rpx;
	}

	.swiper-box {
		height: 150px;
	}

	.swiper-item {
		/* #ifndef APP-NVUE */
		display: flex;
		/* #endif */
		flex-direction: column;
		justify-content: center;
		align-items: center;
		color: #fff;
		height: 300rpx;
		line-height: 300rpx;
	}

	@media screen and (min-width: 500px) {
		.uni-swiper-dot-box {
			width: 400px;
			/* #ifndef APP-NVUE */
			margin: 0 auto;
			/* #endif */
			margin-top: 8px;
		}

		.image {
			width: 100%;
		}
	}
</style>