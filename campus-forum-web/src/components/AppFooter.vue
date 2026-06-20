<template>
  <footer class="app-footer">
    <!-- 顶部波浪装饰 -->
    <div class="footer-wave">
      <svg viewBox="0 0 1440 60" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M0,30 C240,0 480,60 720,30 C960,0 1200,60 1440,30 L1440,60 L0,60 Z" fill="#1a6fc4" />
      </svg>
      <svg class="wave-2" viewBox="0 0 1440 60" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M0,40 C300,10 700,55 1000,35 C1200,20 1350,50 1440,40 L1440,60 L0,60 Z" fill="rgba(26,111,196,0.5)" />
      </svg>
    </div>

    <div class="footer-body">
      <div class="footer-container">
        <div class="footer-grid">
          <!-- 品牌信息 -->
          <div class="footer-brand">
            <div class="brand-logo">
              <span class="brand-icon">🌊</span>
              <span class="brand-name">东海校园论坛</span>
            </div>
            <p class="brand-desc">东海大学官方校园交流平台，连接每一位东海人。</p>
          </div>

          <!-- 快速导航 -->
          <div class="footer-col">
            <h4 class="footer-col-title">快速导航</h4>
            <div class="footer-links">
              <router-link to="/" class="footer-link">首页</router-link>
              <router-link to="/login" class="footer-link">登录</router-link>
              <router-link to="/register" class="footer-link">注册</router-link>
            </div>
          </div>

          <!-- 关于 -->
          <div class="footer-col">
            <h4 class="footer-col-title">关于我们</h4>
            <div class="footer-links">
              <a href="#" class="footer-link">用户协议</a>
              <a href="#" class="footer-link">隐私政策</a>
              <a href="#" class="footer-link">联系方式</a>
            </div>
          </div>
        </div>

        <div class="footer-bottom">
          <p>&copy; 2026 东海校园论坛 · 东海大学 · All rights reserved.</p>
        </div>
      </div>
    </div>
  </footer>
</template>

<script setup>
</script>

<style scoped>
.app-footer {
  margin-top: auto;
  position: relative;
}

/* 波浪顶部 */
.footer-wave {
  position: relative;
  height: 60px;
  overflow: hidden;
  line-height: 0;
}

.footer-wave svg {
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 100%;
}

.footer-wave .wave-2 {
  animation: wave-shift 7s linear infinite;
}

.footer-body {
  background: linear-gradient(160deg, #1a6fc4 0%, #096dd9 50%, #003a8c 100%);
}

.footer-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 32px 20px 24px;
}

.footer-grid {
  display: grid;
  grid-template-columns: 2fr 1fr 1fr;
  gap: 40px;
  margin-bottom: 28px;
}

.footer-brand {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.brand-logo {
  display: flex;
  align-items: center;
  gap: 8px;
}

.brand-icon {
  font-size: 22px;
}

.brand-name {
  font-size: 18px;
  font-weight: 700;
  color: #fff;
}

.brand-desc {
  font-size: 13px;
  color: rgba(255, 255, 255, 0.65);
  line-height: 1.7;
}

.footer-col-title {
  font-size: 14px;
  font-weight: 600;
  color: rgba(255, 255, 255, 0.9);
  margin-bottom: 14px;
  padding-bottom: 8px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.15);
}

.footer-links {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.footer-link {
  font-size: 13px;
  color: rgba(255, 255, 255, 0.6);
  transition: color 0.2s;
}

.footer-link:hover {
  color: #69c0ff;
}

.footer-bottom {
  text-align: center;
  color: rgba(255, 255, 255, 0.4);
  font-size: 12px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  padding-top: 20px;
}

@keyframes wave-shift {
  0%   { transform: translateX(0); }
  50%  { transform: translateX(2%); }
  100% { transform: translateX(0); }
}

@media (max-width: 768px) {
  .footer-grid {
    grid-template-columns: 1fr 1fr;
    gap: 24px;
  }

  .footer-brand {
    grid-column: 1 / -1;
  }
}

@media (max-width: 480px) {
  .footer-grid {
    grid-template-columns: 1fr;
  }
}
</style>

