<template>
  <div class="login-page">
    <!-- 海洋背景装饰层 -->
    <div class="ocean-bg">
      <!-- 柔和光晕：模拟水面反光 -->
      <div class="glow glow-1"></div>
      <div class="glow glow-2"></div>
      <div class="glow glow-3"></div>

      <!-- 知识之船 SVG（精细版） -->
      <div class="sailing-boat">
        <svg viewBox="0 0 160 96" xmlns="http://www.w3.org/2000/svg"
             width="160" height="96" style="display:block;overflow:visible">
          <defs>
            <!-- 船体渐变：顶部白→中部天蓝→底部海蓝 -->
            <linearGradient id="boat-hull-g" x1="0" y1="0" x2="0" y2="1">
              <stop offset="0%"   stop-color="#ffffff" stop-opacity="0.97"/>
              <stop offset="50%"  stop-color="#cce8ff" stop-opacity="0.93"/>
              <stop offset="100%" stop-color="#9ecfee" stop-opacity="0.88"/>
            </linearGradient>
            <!-- 主帆渐变：白→浅蓝 -->
            <linearGradient id="boat-sail-g" x1="0" y1="0" x2="1" y2="1">
              <stop offset="0%"   stop-color="#ffffff" stop-opacity="0.95"/>
              <stop offset="100%" stop-color="#ddf0ff" stop-opacity="0.82"/>
            </linearGradient>
          </defs>

          <!-- ① 船体底部阴影（模拟吃水线下方深色） -->
          <path d="M 18,74 C 10,74 7,76 10,79 Q 80,86 148,79 C 151,76 149,74 142,74 Z"
                fill="rgba(30,100,180,0.18)"/>

          <!-- ② 船体主体（完整弧形轮廓） -->
          <path d="M 16,66
                   C 8,65 4,68 6,73 C 7,77 13,80 20,80
                   Q 80,86 140,80 C 147,79 152,76 151,72
                   C 150,68 146,66 140,66
                   Q 80,62 16,66 Z"
                fill="url(#boat-hull-g)"
                stroke="rgba(255,255,255,0.55)" stroke-width="0.8"/>

          <!-- ③ 船体顶部甲板高光线 -->
          <path d="M 16,66 Q 80,62 140,66"
                fill="none" stroke="rgba(255,255,255,0.85)"
                stroke-width="1.5" stroke-linecap="round"/>

          <!-- ④ 吃水线（船体与水接触的那条线） -->
          <path d="M 20,80 Q 80,86 140,80"
                fill="none" stroke="rgba(120,190,240,0.55)"
                stroke-width="2" stroke-linecap="round"/>

          <!-- ⑤ 船舱 / 甲板室（紧贴甲板，圆角矩形） -->
          <rect x="95" y="57" width="36" height="12" rx="3.5"
                fill="rgba(190,232,255,0.72)"
                stroke="rgba(255,255,255,0.65)" stroke-width="0.9"/>
          <!-- 舷窗 ×2 -->
          <circle cx="106" cy="63" r="3.5"
                  fill="rgba(64,158,255,0.45)"
                  stroke="rgba(255,255,255,0.85)" stroke-width="1"/>
          <circle cx="120" cy="63" r="3.5"
                  fill="rgba(64,158,255,0.45)"
                  stroke="rgba(255,255,255,0.85)" stroke-width="1"/>

          <!-- ⑥ 桅杆 -->
          <line x1="68" y1="12" x2="68" y2="66"
                stroke="rgba(255,255,255,0.97)"
                stroke-width="2.4" stroke-linecap="round"/>

          <!-- ⑦ 主帆（向船尾/右侧展开的大三角帆） -->
          <path d="M 68,14 L 68,65 L 135,62 Z"
                fill="url(#boat-sail-g)"
                stroke="rgba(255,255,255,0.5)" stroke-width="0.9"/>
          <!-- 主帆帆骨线（增加层次感） -->
          <line x1="68" y1="36" x2="112" y2="64"
                stroke="rgba(160,215,255,0.28)" stroke-width="0.8"/>

          <!-- ⑧ 前帆（向船头/左侧展开，浅蓝色） -->
          <path d="M 68,22 L 68,65 L 14,70 Z"
                fill="rgba(186,231,255,0.70)"
                stroke="rgba(255,255,255,0.45)" stroke-width="0.9"/>

          <!-- ⑨ 横帆杆（boom，主帆底边的水平横杆） -->
          <line x1="68" y1="65" x2="133" y2="63"
                stroke="rgba(255,255,255,0.7)"
                stroke-width="2" stroke-linecap="round"/>

          <!-- ⑩ 旗帜（桅杆顶，活泼的海蓝小三角旗） -->
          <path d="M 68,12 L 82,6 L 68,19 Z"
                fill="rgba(105,192,255,0.95)"
                stroke="rgba(255,255,255,0.5)" stroke-width="0.6"/>

          <!-- ⑪ 船身"知识"文字 -->
          <text x="60" y="75" font-size="9" fill="rgba(8,60,140,0.78)"
                font-family="sans-serif" font-weight="bold"
                text-anchor="middle">知识</text>
        </svg>
      </div>

      <!-- 底部波浪 -->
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

      <!-- 气泡（增加数量，大小随机，节奏错开） -->
      <div class="bubble" style="left:5%;width:8px;height:8px;animation-duration:12s;animation-delay:0s;"></div>
      <div class="bubble" style="left:12%;width:5px;height:5px;animation-duration:16s;animation-delay:3s;"></div>
      <div class="bubble" style="left:20%;width:11px;height:11px;animation-duration:10s;animation-delay:1s;"></div>
      <div class="bubble" style="left:28%;width:6px;height:6px;animation-duration:14s;animation-delay:7s;"></div>
      <div class="bubble" style="left:38%;width:9px;height:9px;animation-duration:11s;animation-delay:4.5s;"></div>
      <div class="bubble" style="left:47%;width:5px;height:5px;animation-duration:18s;animation-delay:2s;"></div>
      <div class="bubble" style="left:56%;width:13px;height:13px;animation-duration:9s;animation-delay:6s;"></div>
      <div class="bubble" style="left:65%;width:7px;height:7px;animation-duration:15s;animation-delay:0.5s;"></div>
      <div class="bubble" style="left:74%;width:10px;height:10px;animation-duration:13s;animation-delay:8s;"></div>
      <div class="bubble" style="left:83%;width:6px;height:6px;animation-duration:11s;animation-delay:3.5s;"></div>
      <div class="bubble" style="left:90%;width:8px;height:8px;animation-duration:17s;animation-delay:5s;"></div>
      <div class="bubble" style="left:96%;width:5px;height:5px;animation-duration:10s;animation-delay:9s;"></div>
    </div>

    <div class="login-container">
      <div class="login-card">
        <div class="login-card-stripe"></div>
        <div class="login-card-body">
        <h2 class="login-title">
          <el-icon :size="32" color="#409eff"><ChatDotSquare /></el-icon>
          <span>东海校园论坛</span>
        </h2>

        <!-- 登录类型选择 -->
        <el-tabs v-model="loginType" class="login-tabs">
          <el-tab-pane label="普通登录" name="user">
            <template #label>
              <span class="tab-label">
                <el-icon><User /></el-icon>
                普通登录
              </span>
            </template>
          </el-tab-pane>
          <el-tab-pane label="管理员登录" name="admin">
            <template #label>
              <span class="tab-label">
                <el-icon><Lock /></el-icon>
                管理员登录
              </span>
            </template>
          </el-tab-pane>
        </el-tabs>

        <p class="login-subtitle">
          {{ loginType === 'admin' ? '管理员身份验证' : '欢迎回来' }}
        </p>

        <el-form 
          ref="loginFormRef" 
          :model="loginForm" 
          :rules="loginRules" 
          class="login-form"
        >
          <el-form-item prop="username">
            <el-input
              v-model="loginForm.username"
              placeholder="用户名"
              size="large"
              prefix-icon="User"
            />
          </el-form-item>

          <el-form-item prop="password">
            <el-input
              v-model="loginForm.password"
              type="password"
              placeholder="密码"
              size="large"
              prefix-icon="Lock"
              show-password
              @keyup.enter="handleLogin"
            />
          </el-form-item>

          <el-button 
            type="primary" 
            size="large" 
            class="login-button"
            :loading="loading"
            @click="handleLogin"
          >
            {{ loginType === 'admin' ? '管理员登录' : '登录' }}
          </el-button>
        </el-form>

        <!-- 提示信息 -->
        <el-alert
          v-if="loginType === 'admin'"
          title="提示"
          type="warning"
          :closable="false"
          show-icon
          class="admin-tip"
        >
          仅限管理员账号登录，普通用户请选择"普通登录"
        </el-alert>

        <div class="login-footer">
          <span>还没有账号？</span>
          <router-link to="/register" class="register-link">立即注册</router-link>
        </div>
        </div><!-- end login-card-body -->
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { ElMessage } from 'element-plus'
import { ChatDotSquare, User, Lock } from '@element-plus/icons-vue'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const loginFormRef = ref(null)
const loading = ref(false)
const loginType = ref('user') // 'user' | 'admin'

const loginForm = reactive({
  username: '',
  password: ''
})

const loginRules = {
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' }
  ]
}

const handleLogin = async () => {
  if (!loginFormRef.value) return
  
  await loginFormRef.value.validate(async (valid) => {
    if (valid) {
      loading.value = true
      try {
        await userStore.login(loginForm)
        
        // 获取用户角色
        const userRole = userStore.userInfo?.role
        
        // 如果选择管理员登录，但实际不是管理员
        if (loginType.value === 'admin' && userRole !== 'ADMIN') {
          ElMessage.error('该账号不是管理员，无法以管理员身份登录')
          userStore.logout()
          loading.value = false
          return
        }
        
        ElMessage.success('登录成功')
        
        // 根据登录类型和实际角色跳转
        let redirectPath = route.query.redirect || '/'
        
        if (loginType.value === 'admin' && userRole === 'ADMIN') {
          // 管理员登录直接跳转到管理后台
          redirectPath = '/admin'
        } else if (userRole === 'ADMIN' && loginType.value === 'user') {
          // 管理员选择普通登录，跳转到首页
          redirectPath = '/'
        }
        
        router.push(redirectPath)
      } catch (error) {
        console.error('登录失败：', error)
        ElMessage.error(error.message || '登录失败')
      } finally {
        loading.value = false
      }
    }
  })
}
</script>

<style scoped>
.login-page {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  /* 多层径向渐变叠加，模拟深海层次感 */
  background:
    radial-gradient(ellipse 80% 50% at 20% 30%, rgba(64,158,255,0.25) 0%, transparent 60%),
    radial-gradient(ellipse 60% 40% at 80% 70%, rgba(54,207,201,0.2) 0%, transparent 55%),
    linear-gradient(160deg, #0d5fad 0%, #1282b8 40%, #1aa8b8 75%, #2dc8c0 100%);
  padding: 20px;
  position: relative;
  overflow: hidden;
}

/* 海洋装饰背景 */
.ocean-bg {
  position: absolute;
  inset: 0;
  pointer-events: none;
  overflow: hidden;
}

/* 光晕 - 模拟水面反光，柔和不生硬 */
.glow {
  position: absolute;
  border-radius: 50%;
  filter: blur(60px);
  animation: glow-drift ease-in-out infinite alternate;
}

.glow-1 {
  width: 400px; height: 280px;
  top: -80px; left: -60px;
  background: rgba(105, 192, 255, 0.25);
  animation-duration: 8s;
}

.glow-2 {
  width: 320px; height: 240px;
  bottom: 10%; right: -40px;
  background: rgba(54, 207, 201, 0.2);
  animation-duration: 11s;
  animation-delay: -3s;
}

.glow-3 {
  width: 260px; height: 200px;
  top: 40%; left: 50%;
  background: rgba(186, 231, 255, 0.15);
  animation-duration: 13s;
  animation-delay: -6s;
}

/* 知识之船 */
.sailing-boat {
  position: absolute;
  /* 把 SVG 底部对齐到波浪面附近，hull 底部在 SVG 的 ~83%，
     所以 div 底部比波峰低一点，让船坐在浪上 */
  bottom: 54px;
  left: 8%;
  z-index: 4;
  animation: boat-sail 22s linear infinite alternate;
  filter: drop-shadow(0 6px 12px rgba(8, 50, 110, 0.3));
  /* 防止 SVG inline 产生底部基线空隙 */
  line-height: 0;
}

/* 底部波浪 */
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

/* 气泡 */
.bubble {
  position: absolute;
  bottom: -20px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.2);
  border: 1px solid rgba(255, 255, 255, 0.35);
  animation: bubble-rise ease-in infinite;
}

/* 登录容器 */
.login-container {
  width: 100%;
  max-width: 420px;
  position: relative;
  z-index: 10;
}

.login-card {
  background: rgba(255, 255, 255, 0.93);
  backdrop-filter: blur(16px);
  border-radius: 20px;
  overflow: hidden;
  padding: 0;
  box-shadow: 0 20px 60px rgba(10, 60, 120, 0.28), 0 0 0 1px rgba(255,255,255,0.3);
}

/* 卡片顶部渐变色条 - 独立 div，不再用 ::before 负 margin */
.login-card-stripe {
  height: 5px;
  background: linear-gradient(to right, #409eff, #36cfc9, #69c0ff);
}

.login-card-body {
  padding: 40px 40px 44px;
}

.login-title {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  font-size: 26px;
  font-weight: bold;
  color: #1a2a4a;
  margin-bottom: 8px;
}

.login-title :deep(.el-icon) {
  background: linear-gradient(135deg, #409eff, #36cfc9);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.login-tabs {
  margin-bottom: 16px;
}

.login-tabs :deep(.el-tabs__nav-wrap::after) {
  display: none;
}

.login-tabs :deep(.el-tabs__active-bar) {
  background: linear-gradient(to right, #409eff, #36cfc9);
  height: 3px;
  border-radius: 3px;
}

.tab-label {
  display: flex;
  align-items: center;
  gap: 6px;
}

.login-subtitle {
  text-align: center;
  color: #8fa8c0;
  font-size: 15px;
  margin-bottom: 24px;
}

.login-form {
  margin-bottom: 16px;
}

.admin-tip {
  margin-bottom: 16px;
}

.admin-tip :deep(.el-alert__content) {
  font-size: 13px;
}

.login-button {
  width: 100%;
  margin-top: 8px;
  border-radius: 24px !important;
  font-size: 16px !important;
  height: 44px;
}

.login-footer {
  text-align: center;
  color: #7090aa;
  font-size: 14px;
  margin-top: 8px;
}

.register-link {
  color: #409eff;
  margin-left: 4px;
  font-weight: 500;
  transition: color 0.2s;
}

.register-link:hover {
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
  100% { transform: translate(20px, 15px) scale(1.08); }
}

/* 知识之船：匀速前行，仅竖向轻微随浪起伏 */
@keyframes boat-sail {
  0%   { transform: translateX(0vw)  translateY(0px)  rotate(-0.5deg); }
  12%  { transform: translateX(8vw)  translateY(-5px) rotate(0.4deg);  }
  25%  { transform: translateX(17vw) translateY(3px)  rotate(-0.6deg); }
  38%  { transform: translateX(26vw) translateY(-5px) rotate(0.5deg);  }
  50%  { transform: translateX(35vw) translateY(2px)  rotate(-0.4deg); }
  62%  { transform: translateX(44vw) translateY(-4px) rotate(0.6deg);  }
  75%  { transform: translateX(53vw) translateY(3px)  rotate(-0.5deg); }
  88%  { transform: translateX(61vw) translateY(-4px) rotate(0.4deg);  }
  100% { transform: translateX(70vw) translateY(0px)  rotate(-0.3deg); }
}

@media (max-width: 480px) {
  .login-card-body {
    padding: 28px 24px 36px;
  }
}
</style>

