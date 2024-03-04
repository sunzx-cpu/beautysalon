<template>
	<view class="normal-login-container">
		<view class="logo-content align-center justify-center flex">
			<text class="title">美容院线上问诊与挂号APP</text>
		</view>
		<view class="login-form-content">
			<uni-forms-item label="账号" :label-width="75">
				<uni-easyinput v-model="registerForm.username" placeholder="请输入账号" />
			</uni-forms-item>
			<uni-forms-item label="密码" :label-width="75">
				<uni-easyinput v-model="registerForm.password" type="password" placeholder="请输入密码" />
			</uni-forms-item>
			<uni-forms-item label="确认密码" :label-width="75">
				<uni-easyinput v-model="registerForm.confirmPassword" type="password" placeholder="请输入确认密码" />
			</uni-forms-item>
			<uni-forms-item label="性别" :label-width="75">
				<uni-data-checkbox v-model="registerForm.sex" :localdata="sexs" />
			</uni-forms-item>
			<uni-forms-item label="年龄" :label-width="75">
				<uni-easyinput v-model="registerForm.age" type="number" placeholder="请输入年龄" />
			</uni-forms-item>
			<uni-forms-item label="联系方式" :label-width="75">
				<uni-easyinput v-model="registerForm.phonenumber" type="number" placeholder="请输入联系方式" />
			</uni-forms-item>
			<uni-forms-item label="肤质" :label-width="75">
				<uni-data-select style="background-color: #FFF" v-model="registerForm.skin" :localdata="skinTypeOptions" placeholder="请选择肤质" />
			</uni-forms-item>
			<uni-forms-item label="过敏史" :label-width="75">
				<uni-easyinput type="textarea" v-model="registerForm.allergyHistory" placeholder="请输入过敏史" />
			</uni-forms-item>
			<view class="action-btn">
				<button @click="handleRegister()" class="register-btn cu-btn block bg-blue lg round">注册</button>
			</view>
		</view>
		<view class="xieyi text-center">
			<text @click="handleUserLogin" class="text-blue">使用已有账号登录</text>
		</view>
	</view>
</template>

<script>
	import {
		getCodeImg,
		register
	} from '@/api/login'

	export default {
		data() {
			return {
				codeUrl: "",
				captchaEnabled: true,
				globalConfig: getApp().globalData.config,
				registerForm: {
					username: "",
					password: "",
					confirmPassword: "",
					sex: 0,
					code: "",
					uuid: '',
					age: '',
					phonenumber: '',
					skin: '',
					allergyHistory: ''
				},
				// 单选数据源
				sexs: [{
					text: '男',
					value: 0
				}, {
					text: '女',
					value: 1
				}],
				skinTypeOptions: [],
			}
		},
		created() {
			this.skinTypeOptions = []
			this.getDicts("skin_type").then(response => {
				response.data.forEach(item => {
					let params = {
						value: item.dictValue,
						text: item.dictLabel
					}
					this.skinTypeOptions.push(params);
				})
			});
			// this.getCode()
		},
		methods: {
			// 用户登录
			handleUserLogin() {
				this.$tab.navigateTo(`/pages/login`)
			},
			// 获取图形验证码
			getCode() {
				getCodeImg().then(res => {
					this.captchaEnabled = res.captchaEnabled === undefined ? true : res.captchaEnabled
					if (this.captchaEnabled) {
						this.codeUrl = 'data:image/gif;base64,' + res.img
						this.registerForm.uuid = res.uuid
					}
				})
			},
			// 注册方法
			async handleRegister() {
				if (this.registerForm.username === "") {
					this.$modal.msgError("请输入您的账号")
				} else if (this.registerForm.password === "") {
					this.$modal.msgError("请输入您的密码")
				} else if (this.registerForm.confirmPassword === "") {
					this.$modal.msgError("请再次输入您的密码")
				} else if (this.registerForm.password !== this.registerForm.confirmPassword) {
					this.$modal.msgError("两次输入的密码不一致")
				} else {
					this.$modal.loading("注册中，请耐心等待...")
					this.register()
				}
			},
			// 用户注册
			async register() {
				register(this.registerForm).then(res => {
					this.$modal.closeLoading()
					uni.showModal({
						title: "系统提示",
						content: "恭喜你，您的账号 " + this.registerForm.username + " 注册成功！",
						success: function(res) {
							if (res.confirm) {
								uni.redirectTo({
									url: `/pages/login`
								});
							}
						}
					})
				}).catch(() => {
					if (this.captchaEnabled) {
						this.getCode()
					}
				})
			},
			// 注册成功后，处理函数
			registerSuccess(result) {
				// 设置用户信息
				this.$store.dispatch('GetInfo').then(res => {
					this.$tab.reLaunch('/pages/index')
				})
			}
		}
	}
</script>

<style lang="scss">
	page {
		background-color: #ffffff;
	}

	.normal-login-container {
		width: 100%;

		.logo-content {
			width: 100%;
			font-size: 21px;
			text-align: center;
			padding-top: 5%;

			image {
				border-radius: 4px;
			}

			.title {
				margin-left: 10px;
			}
		}

		.login-form-content {
			text-align: center;
			margin: 20px auto;
			margin-top: 5%;
			width: 80%;

			.input-item {
				margin: 20px auto;
				background-color: #f5f6f7;
				height: 45px;
				border-radius: 20px;

				.icon {
					font-size: 38rpx;
					margin-left: 10px;
					color: #999;
				}

				.input {
					width: 100%;
					font-size: 14px;
					line-height: 20px;
					text-align: left;
					padding-left: 15px;
				}

			}

			.register-btn {
				margin-top: 40px;
				height: 45px;
			}

			.xieyi {
				color: #333;
				margin-top: 20px;
			}

			.login-code {
				height: 38px;
				float: right;

				.login-code-img {
					height: 38px;
					position: absolute;
					margin-left: 10px;
					width: 200rpx;
				}
			}
		}
	}
</style>