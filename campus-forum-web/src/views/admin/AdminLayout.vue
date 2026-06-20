<template>
  <div class="admin-layout">
    <el-container>
      <!-- 侧边栏 -->
      <el-aside width="210px" class="admin-aside">
        <div class="admin-logo">
          <div class="admin-logo-icon">
            <el-icon :size="20"><Setting /></el-icon>
          </div>
          <span>管理后台</span>
        </div>
        <el-menu
          :default-active="$route.path"
          router
          class="admin-menu"
        >
          <el-menu-item index="/admin/posts">
            <el-icon><Document /></el-icon>
            <span>帖子管理</span>
          </el-menu-item>
          <el-menu-item index="/admin/categories">
            <el-icon><FolderOpened /></el-icon>
            <span>板块管理</span>
          </el-menu-item>
          <el-menu-item index="/admin/users">
            <el-icon><User /></el-icon>
            <span>用户管理</span>
          </el-menu-item>
          <el-menu-item index="/admin/reports">
            <el-icon><Warning /></el-icon>
            <span>举报管理</span>
          </el-menu-item>
          <el-menu-item index="/admin/knowledge">
            <el-icon><Reading /></el-icon>
            <span>知识库管理</span>
          </el-menu-item>
        </el-menu>
        
        <div class="admin-footer">
          <el-button class="back-btn" @click="backToHome">
            <el-icon><Back /></el-icon>
            返回前台
          </el-button>
        </div>
      </el-aside>

      <!-- 主内容区 -->
      <el-container>
        <el-header class="admin-header">
          <div class="admin-header-content">
            <div class="admin-page-title">
              <div class="title-accent"></div>
              <h2>{{ $route.meta.title || '管理后台' }}</h2>
            </div>
            <div class="header-right">
              <el-button type="primary" @click="backToHome">
                <el-icon><Back /></el-icon>
                返回前台
              </el-button>
              <div class="admin-user">
                <el-avatar :size="34" :src="adminAvatarUrl">
                  {{ userInfo?.nickname?.charAt(0) || 'A' }}
                </el-avatar>
                <span>{{ userInfo?.nickname || userInfo?.username }}</span>
              </div>
            </div>
          </div>
        </el-header>

        <el-main class="admin-main">
          <router-view />
        </el-main>
      </el-container>
    </el-container>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'
import {
  Setting,
  Document,
  FolderOpened,
  User,
  Warning,
  Back,
  Reading
} from '@element-plus/icons-vue'

const router = useRouter()
const userStore = useUserStore()
const BASE_URL = import.meta.env.VITE_API_BASE_URL || ''

const userInfo = computed(() => userStore.userInfo)
const adminAvatarUrl = computed(() => {
  const src = userInfo.value?.avatar
  if (!src) return ''
  if (src.startsWith('http')) return src
  return BASE_URL + src
})

const backToHome = () => {
  router.push('/')
}
</script>

<style scoped>
.admin-layout {
  min-height: 100vh;
  background-color: #f0f8ff;
}

.el-container {
  min-height: 100vh;
}

/* 侧边栏 - 深海渐变 */
.admin-aside {
  background: linear-gradient(180deg, #0a3d7a 0%, #0d5fad 40%, #0e7fbc 100%);
  display: flex;
  flex-direction: column;
  box-shadow: 2px 0 12px rgba(10, 61, 122, 0.2);
}

/* Logo 区域 */
.admin-logo {
  height: 64px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  color: #fff;
  font-size: 17px;
  font-weight: 700;
  border-bottom: 1px solid rgba(255, 255, 255, 0.12);
  background: rgba(0, 0, 0, 0.12);
  letter-spacing: 0.5px;
}

.admin-logo-icon {
  width: 34px;
  height: 34px;
  border-radius: 8px;
  background: linear-gradient(135deg, #409eff, #36cfc9);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.4);
}

/* 菜单 */
.admin-menu {
  flex: 1;
  border-right: none;
  background: transparent;
  padding: 8px 0;
}

.admin-menu :deep(.el-menu-item) {
  color: rgba(255, 255, 255, 0.7);
  border-radius: 8px;
  margin: 2px 10px;
  height: 44px;
  line-height: 44px;
  transition: all 0.2s;
}

.admin-menu :deep(.el-menu-item:hover) {
  color: #fff;
  background: rgba(255, 255, 255, 0.1);
}

.admin-menu :deep(.el-menu-item.is-active) {
  color: #fff;
  background: linear-gradient(135deg, rgba(64,158,255,0.55), rgba(54,207,201,0.45));
  box-shadow: 0 2px 8px rgba(64, 158, 255, 0.3);
}

.admin-menu :deep(.el-menu-item.is-active::before) {
  content: '';
  position: absolute;
  left: -10px;
  top: 50%;
  transform: translateY(-50%);
  width: 3px;
  height: 20px;
  background: #69c0ff;
  border-radius: 3px;
}

/* 底部返回按钮 */
.admin-footer {
  padding: 14px 12px;
  border-top: 1px solid rgba(255, 255, 255, 0.15);
}

.back-btn {
  width: 100%;
  color: #fff !important;
  background: rgba(64, 158, 255, 0.25) !important;
  border: 1px solid rgba(105, 192, 255, 0.5) !important;
  border-radius: 8px;
  font-weight: 500;
  transition: all 0.2s;
}

.back-btn:hover {
  background: rgba(64, 158, 255, 0.45) !important;
  border-color: #69c0ff !important;
  box-shadow: 0 0 10px rgba(64, 158, 255, 0.35);
}

/* 顶部 Header */
.admin-header {
  background: linear-gradient(to right, #ffffff 50%, #e6f4ff 100%);
  box-shadow: 0 2px 12px rgba(64, 158, 255, 0.08);
  border-bottom: 1px solid rgba(64, 158, 255, 0.1);
  padding: 0 24px;
}

.admin-header-content {
  height: 100%;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.admin-page-title {
  display: flex;
  align-items: center;
  gap: 10px;
}

.title-accent {
  width: 4px;
  height: 20px;
  background: linear-gradient(to bottom, #409eff, #36cfc9);
  border-radius: 4px;
}

.admin-header h2 {
  font-size: 17px;
  font-weight: 600;
  color: #1a2a4a;
  margin: 0;
}

.header-right {
  display: flex;
  align-items: center;
  gap: 12px;
}

.admin-user {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #4a6080;
  font-size: 14px;
  padding: 4px 12px;
  border-radius: 20px;
  transition: background 0.2s;
}

.admin-user:hover {
  background: #e6f4ff;
}

.admin-main {
  padding: 24px;
  background: #f0f8ff;
}
</style>

