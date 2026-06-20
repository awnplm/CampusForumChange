<template>
  <header class="app-header">
    <div class="header-container">
      <div class="header-left">
        <router-link to="/" class="logo">
          <div class="logo-icon-wrap">
            <el-icon :size="26"><ChatDotSquare /></el-icon>
          </div>
          <span class="logo-text">东海校园论坛</span>
        </router-link>

        <nav class="nav-menu">
          <router-link to="/" class="nav-item">首页</router-link>
          <el-dropdown v-if="categories.length > 0" trigger="hover">
            <span class="nav-item" :class="{ 'is-active': isCategoryActive }">
              板块 <el-icon class="el-icon--right"><arrow-down /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item
                  v-for="category in categories"
                  :key="category.id"
                >
                  <router-link :to="`/category/${category.id}`">
                    {{ category.name }}
                  </router-link>
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </nav>
      </div>

      <!-- 搜索框 -->
      <div class="header-center">
        <el-input
          v-model="searchKeyword"
          placeholder="搜索帖子标题或内容..."
          class="search-input"
          clearable
          @keyup.enter="handleSearch"
        >
          <template #prefix>
            <el-icon><Search /></el-icon>
          </template>
          <template #append>
            <el-button :icon="Search" @click="handleSearch">搜索</el-button>
          </template>
        </el-input>
      </div>

      <div class="header-right">
        <el-button type="primary" @click="goToCreate" v-if="isLoggedIn">
          <el-icon><EditPen /></el-icon>
          <span>发帖</span>
        </el-button>

        <div v-if="isLoggedIn" class="user-section">
          <el-dropdown trigger="hover">
            <div class="user-info">
              <el-avatar :size="36" :src="headerAvatarUrl">
                {{ userInfo?.nickname?.charAt(0) || "U" }}
              </el-avatar>
              <span class="username">{{
                userInfo?.nickname || userInfo?.username
              }}</span>
            </div>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item @click="goToProfile">
                  <el-icon><User /></el-icon> 个人中心
                </el-dropdown-item>
                <el-dropdown-item @click="goToFavorites">
                  <el-icon><Star /></el-icon> 我的收藏
                </el-dropdown-item>
                <el-dropdown-item v-if="isAdmin" @click="goToAdmin">
                  <el-icon><Setting /></el-icon> 管理后台
                </el-dropdown-item>
                <el-dropdown-item divided @click="handleLogout">
                  <el-icon><SwitchButton /></el-icon> 退出登录
                </el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>

        <div v-else class="auth-buttons">
          <el-button @click="goToLogin">登录</el-button>
          <el-button type="primary" @click="goToRegister">注册</el-button>
        </div>
      </div>
    </div>
    <!-- 波浪下边框 -->
    <div class="header-wave">
      <WaveDecoration size="sm" />
    </div>
  </header>
</template>

<script setup>
import { ref, computed, onMounted } from "vue";
import { useRouter, useRoute } from "vue-router";
import { useUserStore } from "@/stores/user";
import { useCategoryStore } from "@/stores/category";
import { ElMessage, ElMessageBox } from "element-plus";
import WaveDecoration from "./WaveDecoration.vue";
import {
  ChatDotSquare,
  ArrowDown,
  EditPen,
  User,
  SwitchButton,
  Setting,
  Search,
  Star,
} from "@element-plus/icons-vue";

const router = useRouter();
const route = useRoute();
const userStore = useUserStore();
const categoryStore = useCategoryStore();
const BASE_URL = import.meta.env.VITE_API_BASE_URL || '';

const isLoggedIn = computed(() => userStore.isLoggedIn);
const userInfo = computed(() => userStore.userInfo);
const categories = computed(() => categoryStore.categories);
const isAdmin = computed(() => userStore.isAdmin);
const isCategoryActive = computed(() => route.path.startsWith("/category/"));
const headerAvatarUrl = computed(() => {
  const src = userInfo.value?.avatar;
  if (!src) return "";
  if (src.startsWith("http")) return src;
  return BASE_URL + src;
});

const searchKeyword = ref("");

onMounted(() => {
  categoryStore.fetchCategories();
});

const goToLogin = () => {
  router.push("/login");
};

const goToRegister = () => {
  router.push("/register");
};

const goToProfile = () => {
  router.push("/profile");
};

const goToFavorites = () => {
  router.push("/favorites");
};

const goToCreate = () => {
  const query = {};

  if (route.path === "/" && route.query.categoryId) {
    const id = Number(route.query.categoryId);
    if (Number.isFinite(id)) {
      query.categoryId = String(id);
    }
  }

  if (route.name === "category" && route.params.id) {
    const id = Number(route.params.id);
    if (Number.isFinite(id)) {
      query.categoryId = String(id);
    }
  }

  router.push({ path: "/post/create", query });
};

const goToAdmin = () => {
  router.push("/admin");
};

const handleSearch = () => {
  const keyword = searchKeyword.value.trim();
  if (!keyword) {
    ElMessage.warning("请输入搜索关键词");
    return;
  }

  // 跳转到首页并传递搜索关键词
  router.push({
    path: "/",
    query: { keyword },
  });
};

const handleLogout = () => {
  ElMessageBox.confirm("确定要退出登录吗？", "提示", {
    confirmButtonText: "确定",
    cancelButtonText: "取消",
    type: "warning",
  })
    .then(() => {
      userStore.logout();
      ElMessage.success("退出成功");
      router.push("/login");
    })
    .catch(() => {});
};
</script>

<style scoped>
.app-header {
  background: linear-gradient(90deg, #fafdff 0%, #eef8ff 55%, #e2f3ff 100%);
  position: sticky;
  top: 0;
  z-index: 1000;
  padding-bottom: 0;
  border-bottom: 1px solid rgba(64, 158, 255, 0.12);
  box-shadow: 0 4px 18px rgba(54, 126, 197, 0.08);
}

.header-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
  height: 64px;
  display: grid;
  grid-template-columns: auto 1fr auto;
  gap: 16px;
  align-items: center;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 24px;
}

.header-center {
  display: flex;
  justify-content: center;
  align-items: center;
  max-width: 440px;
  width: 100%;
  margin: 0 auto;
}

.search-input {
  width: 100%;
}

.search-input :deep(.el-input__wrapper) {
  height: 34px;
  border-radius: 999px 0 0 999px;
  background: linear-gradient(
    to right,
    rgba(255, 255, 255, 0.95),
    rgba(245, 252, 255, 0.9)
  );
  border: 1px solid rgba(64, 158, 255, 0.2);
  box-shadow:
    inset 0 1px 0 rgba(255, 255, 255, 0.8),
    0 2px 8px rgba(64, 158, 255, 0.06);
}

.search-input :deep(.el-input-group__append) {
  height: 34px;
  padding: 0;
  border: none;
  border-radius: 0 999px 999px 0;
  background: transparent;
  box-shadow: none;
}

.search-input :deep(.el-input-group__append .el-button) {
  height: 34px;
  padding: 0 14px;
  color: #fff;
  border: none;
  border-radius: 0 999px 999px 0;
  background: linear-gradient(135deg, #409eff, #36cfc9);
  font-weight: 600;
  transition: all 0.22s;
}

.search-input :deep(.el-input-group__append .el-button:hover) {
  filter: brightness(1.06);
  box-shadow: 0 4px 12px rgba(64, 158, 255, 0.28);
}

.search-input :deep(.el-input-group__append .el-button:active) {
  transform: translateY(1px);
  filter: brightness(0.96);
}

/* 搜索框聚焦边框变海蓝 */
.search-input :deep(.el-input__wrapper:focus-within) {
  box-shadow: 0 0 0 1px #409eff inset;
}

/* Logo */
.logo {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
  transition: transform 0.3s ease;
}

.logo:hover {
  transform: scale(1.04);
}

.logo-icon-wrap {
  width: 38px;
  height: 38px;
  border-radius: 10px;
  background: linear-gradient(135deg, #409eff, #36cfc9);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #fff;
  box-shadow: 0 3px 10px rgba(64, 158, 255, 0.35);
  animation: float-gentle 3s ease-in-out infinite;
}

.logo-text {
  font-size: 20px;
  font-weight: 700;
  background: linear-gradient(135deg, #409eff, #36cfc9);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.nav-menu {
  display: flex;
  gap: 8px;
  align-items: center;
  border-radius: 999px;
}

.nav-item {
  color: #4f6483;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.24s;
  display: flex;
  align-items: center;
  position: relative;
  height: 32px;
  padding: 0 13px;
  border-radius: 999px;
}

.nav-item::after {
  display: none;
}

.nav-item:hover {
  color: #1f9be8;
  background: rgba(64, 158, 255, 0.12);
}

.nav-item.router-link-active,
.nav-item.router-link-exact-active {
  color: #1f9be8;
  background: transparent;
  box-shadow: none;
  font-weight: 600;
}

.nav-item.is-active {
  color: #fff;
  background: linear-gradient(135deg, #409eff, #36cfc9);
  box-shadow: 0 4px 10px rgba(64, 158, 255, 0.3);
}

.header-right {
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-section {
  margin-left: 0;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  height: 42px;
  padding: 0 12px 0 6px;
  border-radius: 999px;
  transition: all 0.24s;
  color: #4f6483;
}

.user-info:hover {
  color: #1f9be8;
  background: rgba(64, 158, 255, 0.12);
}

.user-info:active,
.user-info:focus-within {
  color: #1f9be8;
  background: rgba(64, 158, 255, 0.16);
  transform: translateY(1px);
}

.nav-item:focus,
.nav-item:focus-visible,
.user-info:focus,
.user-info:focus-visible {
  outline: none;
  box-shadow: none;
}

.nav-menu :deep(.el-tooltip__trigger:focus-visible),
.user-section :deep(.el-tooltip__trigger:focus-visible),
.user-section :deep(.el-dropdown-selfdefine:focus-visible) {
  outline: none !important;
  box-shadow: none !important;
}

.username {
  font-size: 13px;
  color: #4a6080;
  font-weight: 500;
}

.auth-buttons {
  display: flex;
  gap: 8px;
}

/* 波浪底部 */
.header-wave {
  width: 100%;
  margin-top: -2px;
}

@keyframes float-gentle {
  0%,
  100% {
    transform: translateY(0px);
  }
  50% {
    transform: translateY(-3px);
  }
}

@media (max-width: 968px) {
  .header-container {
    grid-template-columns: 1fr;
    grid-template-rows: auto auto;
    height: auto;
    padding: 10px 16px;
    gap: 10px;
  }

  .header-left {
    grid-column: 1;
    grid-row: 1;
  }

  .header-center {
    grid-column: 1;
    grid-row: 2;
    max-width: 100%;
  }

  .header-right {
    position: absolute;
    right: 16px;
    top: 12px;
  }

  .nav-menu {
    display: none;
  }
}

@media (max-width: 768px) {
  .header-container {
    padding: 0 12px;
  }

  .logo-text {
    display: none;
  }

  .username {
    display: none;
  }

  .header-right .el-button span {
    display: none;
  }
}
</style>
