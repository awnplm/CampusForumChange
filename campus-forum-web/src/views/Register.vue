<template>
  <div class="register-page">
    <!-- 海洋背景装饰层 -->
    <div class="ocean-bg">
      <div class="glow glow-1"></div>
      <div class="glow glow-2"></div>
      <div class="glow glow-3"></div>
      <div class="wave-wrap wave-wrap-1">
        <svg viewBox="0 0 1440 120" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
          <path d="M0,60 C180,100 360,20 540,60 C720,100 900,20 1080,55 C1200,80 1320,40 1440,60 L1440,120 L0,120 Z" fill="rgba(255,255,255,0.14)" />
        </svg>
      </div>
      <div class="wave-wrap wave-wrap-2">
        <svg viewBox="0 0 1440 100" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
          <path d="M0,50 C240,10 480,85 720,50 C960,15 1200,75 1440,50 L1440,100 L0,100 Z" fill="rgba(255,255,255,0.09)" />
        </svg>
      </div>
      <div class="bubble" style="left:15%;width:9px;height:9px;animation-duration:12s;animation-delay:1s;"></div>
      <div class="bubble" style="left:45%;width:11px;height:11px;animation-duration:10s;animation-delay:5s;"></div>
      <div class="bubble" style="left:75%;width:8px;height:8px;animation-duration:15s;animation-delay:2s;"></div>
    </div>

    <div class="register-container">
      <div class="register-card">
        <div class="register-card-stripe"></div>
        <div class="register-card-body">
        <h2 class="register-title">
          <el-icon :size="32" color="#409eff"><ChatDotSquare /></el-icon>
          <span>东海校园论坛</span>
        </h2>
        <p class="register-subtitle">创建新账号</p>

        <el-form 
          ref="registerFormRef" 
          :model="registerForm" 
          :rules="registerRules" 
          class="register-form"
        >
          <el-form-item prop="username">
            <el-input
              v-model="registerForm.username"
              placeholder="用户名"
              size="large"
              prefix-icon="User"
            />
          </el-form-item>

          <el-form-item prop="email">
            <el-input
              v-model="registerForm.email"
              placeholder="邮箱"
              size="large"
              prefix-icon="Message"
            />
          </el-form-item>

          <el-form-item prop="nickname">
            <el-input
              v-model="registerForm.nickname"
              placeholder="昵称"
              size="large"
              prefix-icon="UserFilled"
            />
          </el-form-item>

          <el-form-item prop="password">
            <el-input
              v-model="registerForm.password"
              type="password"
              placeholder="密码"
              size="large"
              prefix-icon="Lock"
              show-password
            />
          </el-form-item>

          <el-form-item prop="confirmPassword">
            <el-input
              v-model="registerForm.confirmPassword"
              type="password"
              placeholder="确认密码"
              size="large"
              prefix-icon="Lock"
              show-password
              @keyup.enter="handleRegister"
            />
          </el-form-item>

          <el-button 
            type="primary" 
            size="large" 
            class="register-button"
            :loading="loading"
            @click="handleRegister"
          >
            注册
          </el-button>
        </el-form>

        <div class="register-footer">
          <span>已有账号？</span>
          <router-link to="/login" class="login-link">立即登录</router-link>
        </div>
        </div><!-- end register-card-body -->
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { ChatDotSquare } from '@element-plus/icons-vue'

const router = useRouter()
const userStore = useUserStore()

const registerFormRef = ref(null)
const loading = ref(false)

const registerForm = reactive({
  username: '',
  email: '',
  nickname: '',
  password: '',
  confirmPassword: ''
})

const validateConfirmPassword = (rule, value, callback) => {
  if (value === '') {
    callback(new Error('请再次输入密码'))
  } else if (value !== registerForm.password) {
    callback(new Error('两次输入的密码不一致'))
  } else {
    callback()
  }
}

const registerRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { pattern: /^[a-zA-Z0-9_]+$/, message: '用户名只能包含字母、数字和下划线', trigger: 'blur' }
  ],
  email: [
    { required: true, message: '请输入邮箱', trigger: 'blur' },
    { type: 'email', message: '请输入正确的邮箱地址', trigger: 'blur' }
  ],
  nickname: [
    { required: true, message: '请输入昵称', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' }
  ],
  confirmPassword: [
    { required: true, message: '请确认密码', trigger: 'blur' },
    { validator: validateConfirmPassword, trigger: 'blur' }
  ]
}

const handleRegister = async () => {
  if (!registerFormRef.value) return
  
  await registerFormRef.value.validate(async (valid) => {
    if (valid) {
      loading.value = true
      try {
        const { confirmPassword, ...data } = registerForm
        await userStore.register(data)
        
        ElMessage.success('注册成功，请登录')
        router.push('/login')
      } catch (error) {
        console.error('注册失败：', error)
        ElMessage.error(error.message || '注册失败')
      } finally {
        loading.value = false
      }
    }
  })
}
</script>

<style scoped>
.register-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background:
    radial-gradient(ellipse 80% 50% at 20% 30%, rgba(64,158,255,0.25) 0%, transparent 60%),
    radial-gradient(ellipse 60% 40% at 80% 70%, rgba(54,207,201,0.2) 0%, transparent 55%),
    linear-gradient(160deg, #0d5fad 0%, #1282b8 40%, #1aa8b8 75%, #2dc8c0 100%);
  padding: 20px;
  position: relative;
  overflow: hidden;
}

.ocean-bg {
  position: absolute;
  inset: 0;
  pointer-events: none;
  overflow: hidden;
}

.glow {
  position: absolute;
  border-radius: 50%;
  filter: blur(60px);
  animation: glow-drift ease-in-out infinite alternate;
}

.glow-1 {
  width: 380px; height: 260px;
  top: -60px; right: -40px;
  background: rgba(105, 192, 255, 0.22);
  animation-duration: 9s;
}

.glow-2 {
  width: 300px; height: 220px;
  bottom: 5%; left: -30px;
  background: rgba(54, 207, 201, 0.18);
  animation-duration: 12s;
  animation-delay: -4s;
}

.glow-3 {
  width: 240px; height: 180px;
  top: 50%; left: 45%;
  background: rgba(186, 231, 255, 0.12);
  animation-duration: 14s;
  animation-delay: -7s;
}

.wave-wrap {
  position: absolute;
  bottom: 0;
  left: 0;
  width: 200%;
  height: 120px;
}

.wave-wrap svg {
  width: 100%;
  height: 100%;
}

.wave-wrap-1 {
  animation: wave-move 12s ease-in-out infinite alternate;
}

.wave-wrap-2 {
  height: 100px;
  bottom: 8px;
  animation: wave-move-reverse 9s ease-in-out infinite alternate;
}

.bubble {
  position: absolute;
  bottom: -20px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.18);
  border: 1px solid rgba(255, 255, 255, 0.3);
  animation: bubble-rise ease-in infinite;
}

.register-container {
  width: 100%;
  max-width: 420px;
  position: relative;
  z-index: 10;
}

.register-card {
  background: rgba(255, 255, 255, 0.93);
  backdrop-filter: blur(16px);
  border-radius: 20px;
  overflow: hidden;
  padding: 0;
  box-shadow: 0 20px 60px rgba(10, 60, 120, 0.28), 0 0 0 1px rgba(255,255,255,0.3);
}

.register-card-stripe {
  height: 5px;
  background: linear-gradient(to right, #409eff, #36cfc9, #69c0ff);
}

.register-card-body {
  padding: 36px 40px 40px;
}

.register-title {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  font-size: 26px;
  font-weight: bold;
  color: #1a2a4a;
  margin-bottom: 6px;
}

.register-subtitle {
  text-align: center;
  color: #8fa8c0;
  font-size: 15px;
  margin-bottom: 24px;
}

.register-form {
  margin-bottom: 16px;
}

.register-button {
  width: 100%;
  margin-top: 8px;
  border-radius: 24px !important;
  font-size: 16px !important;
  height: 44px;
}

.register-footer {
  text-align: center;
  color: #7090aa;
  font-size: 14px;
}

.login-link {
  color: #409eff;
  margin-left: 4px;
  font-weight: 500;
  transition: color 0.2s;
}

.login-link:hover {
  color: #36cfc9;
}

@keyframes wave-move {
  0%   { transform: translateX(0); }
  100% { transform: translateX(-8%); }
}

@keyframes wave-move-reverse {
  0%   { transform: translateX(-8%); }
  100% { transform: translateX(0); }
}

@keyframes bubble-rise {
  0%   { transform: translateY(0) scale(1);   opacity: 0.4; }
  70%  { opacity: 0.2; }
  100% { transform: translateY(-110vh) scale(1.1); opacity: 0; }
}

@keyframes glow-drift {
  0%   { transform: translate(0, 0) scale(1); }
  100% { transform: translate(18px, 12px) scale(1.07); }
}

@media (max-width: 480px) {
  .register-card-body {
    padding: 28px 24px 34px;
  }
}
</style>

