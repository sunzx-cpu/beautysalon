<template>
	<view class="content">
		<view class="container">
			<!-- 日期列表 -->
			<scroll-view class="scroll-view_H b-t b-b" scroll-x>
				<block v-for="(item,index) in dateArr" :key="index">
					<div class="flex-box" @click="selectDateEvent(index,item)" :class="{ borderb: index==dateActive}">
						<view class="date-box" :style="{color:index==dateActive?selectedTabColor:'#333'}">
							<text>{{item}}</text>
						</view>
					</div>
				</block>
			</scroll-view>

			<!-- 时间选项 -->
			<view class="time-box">
				<template v-for="(item,index) in timeArr">
					<view class="item" :key="index">
						<view class="item-box" :class="{'disable':item.status === '0' ? false : true,
						'active': item.status === '0' ? index == timeActive : ''}"
							:style="{color:index == timeActive?selectedItemColor:'#333'}"
							@click="selectTimeEvent(index,item)">
							<text>{{item.startTime}}</text>
							<text class="all">{{item.status === '1'?disableText:undisableText}}</text>
						</view>
					</view>
				</template>
			</view>
		</view>
		<view class="bottom">
			<view class="show-time">
				预约时间：{{orderDateTime}}
			</view>
			<button form-type="submit" type="default" size="mini" class="submit-btn" @click="handleSubmit">
				确认预约
			</button>

		</view>
	</view>
</template>

<script>
	import {
		initData,
		initTime,
		timeStamp,
		currentTime
	} from '../utils/date.js'
	export default {
		name: 'times',
		model: {
			prop: "showPop",
			event: "change"
		},
		props: {
			disableText: { //禁用显示的文本
				type: String,
				default: "已约满"
			},
			undisableText: { //未禁用显示的文本
				type: String,
				default: "可预约"
			},
			selectedTabColor: { // 日期栏选中的颜色
				type: String,
				default: "#FB4B5C"
			},
			selectedItemColor: { // 时间选中的颜色
				type: String,
				default: "#FB4B5C"
			},
			dateArr: { // 日期
				type: Array,
				default () {
					return []
				}
			},
			timeArr: { // 时间
				type: Array,
				default () {
					return []
				}
			},
			scheduleList: {}
		},
		data() {
			return {
				orderDateTime: '暂无选择', // 选中时间
				nowDate: "", // 当前日期
				dateActive: 0, //选中的日期索引
				timeActive: 0, //选中的时间索引
				timeQuanBeginIndex: 0, //时间段开始的下标
				selectDate: "", //选择的日期
				schedule: null,
			}
		},
		created(props) {
			this.initOnload()
		},
		methods: {
			initOnload() {
				let isFullTime = true
				this.timeActive = -1
				this.orderDateTime = isFullTime ? "暂无选择" : this.selectDate
				this.schedule = {}
			},

			// 日期选择事件
			selectDateEvent(index, item) {
				this.dateActive = index
				this.selectDate = item
				this.initOnload()
				this.$emit('selectDate', item)
			},

			// 时间选择事件
			selectTimeEvent(index, item) {
				if (item.status === '0') {
					this.timeActive = index
					this.orderDateTime = `${item.workDate} ${item.startTime}`
					this.schedule = item
				}
			},
			handleSubmit() {
				this.$emit('change', this.schedule)
			}
		}
	}
</script>
<style lang="scss" scoped>
	@import './pretty-times.scss';

	page {
		height: 100%;
	}

	.content {
		text-align: center;
		height: 100%;
	}

	/* 两个按钮 */
	.bottom {
		display: flex;
		flex-direction: row;
		position: fixed;
		bottom: 8px;
		top: auto;
		left: 0px;
		width: 100%;
		background-color: #fff;
	}

	.show-time {
		width: 70%;
		height: 47px;
		color: #505050;
		background-color: rgba(255, 255, 255, 1);
		font-size: 15px;
		line-height: 47px;
		text-align: center;
	}

	.submit-btn {
		width: 25%;
		height: 40px;
		color: white;
		background-color: #FB4B5C;
		font-size: 15px;
		line-height: 40px;
		text-align: center;
		margin: auto;
		padding: 0;
	}

	.fontw {
		font-weight: bold;
	}

	.borderb {
		border-bottom: 2px solid #FB4B5C;
	}
</style>