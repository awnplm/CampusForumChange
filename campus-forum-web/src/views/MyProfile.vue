<template>
  <MainLayout>
    <div class="my-profile-page">
      <el-row :gutter="20">
        <!-- 左侧：用户信息 -->
        <el-col :xs="24" :sm="24" :md="8">
          <el-card class="profile-card">
            <div class="profile-header">
              <el-avatar :size="100" :src="avatarUrl">
                {{ userInfo?.nickname?.charAt(0) || 'U' }}
              </el-avatar>
              <h3 class="profile-name">{{ userInfo?.nickname || userInfo?.username }}</h3>
              <p class="profile-username">@{{ userInfo?.username }}</p>
              <el-tag v-if="userInfo?.role === 'ADMIN'" type="danger" size="small">
                管理员
              </el-tag>
            </div>

            <div class="profile-info">
              <div class="info-item" v-if="userInfo?.bio">
                <span class="info-label">个人简介</span>
                <span class="info-value">{{ userInfo?.bio }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">邮箱</span>
                <span class="info-value">{{ userInfo?.email }}</span>
              </div>
              <div class="info-item">
                <span class="info-label">注册时间</span>
                <span class="info-value">{{ formatTime(userInfo?.createTime) }}</span>
              </div>
            </div>

            <div class="profile-actions">
              <el-button type="primary" plain @click="openEditDialog">
                <el-icon><Edit /></el-icon>
                编辑资料
              </el-button>
            </div>
          </el-card>
        </el-col>

        <!-- 右侧：我的帖子 -->
        <el-col :xs="24" :sm="24" :md="16">
          <el-card class="posts-card">
            <template #header>
              <div class="card-header">
                <span class="header-title">我的帖子</span>
                <el-button type="primary" size="small" @click="goToCreate">
                  <el-icon><EditPen /></el-icon>
                  发帖
                </el-button>
              </div>
            </template>

            <div v-loading="loading" class="post-list">
              <template v-if="posts.length > 0">
                <PostCard 
                  v-for="post in posts" 
                  :key="post.id" 
                  :post="post" 
                />
              </template>
              <el-empty v-else description="还没有发布过帖子" />
            </div>

            <div class="pagination" v-if="total > 0">
              <el-pagination
                v-model:current-page="pageNum"
                v-model:page-size="pageSize"
                :total="total"
                :page-sizes="[10, 20, 50]"
                layout="total, sizes, prev, pager, next"
                @size-change="handleSizeChange"
                @current-change="handlePageChange"
              />
            </div>
          </el-card>
        </el-col>
      </el-row>

      <!-- 编辑资料弹窗 -->
      <el-dialog
        v-model="editDialogVisible"
        title="编辑资料"
        width="480px"
        class="edit-profile-dialog"
        :close-on-click-modal="false"
        @closed="resetEditForm"
      >
        <el-form
          ref="editFormRef"
          :model="editForm"
          :rules="editRules"
          label-width="80px"
        >
          <!-- 头像上传 -->
          <el-form-item label="头像">
            <div class="avatar-upload-area">
              <el-avatar :size="80" :src="editForm.avatarPreview || avatarUrl" class="preview-avatar">
                {{ userInfo?.nickname?.charAt(0) || 'U' }}
              </el-avatar>
              <div class="upload-hint">
                <el-upload
                  action="#"
                  :show-file-list="false"
                  :before-upload="handleAvatarUpload"
                  accept="image/jpeg,image/png,image/gif,image/webp"
                >
                  <el-button size="small" :loading="avatarUploading">
                    <el-icon><Upload /></el-icon>
                    {{ avatarUploading ? '上传中...' : '更换头像' }}
                  </el-button>
                </el-upload>
                <p class="upload-tip">支持 JPG、PNG、GIF、WEBP，最大 5MB</p>
              </div>
            </div>
          </el-form-item>

          <!-- 昵称 -->
          <el-form-item label="昵称" prop="nickname">
            <el-input
              v-model="editForm.nickname"
              placeholder="请输入昵称"
              maxlength="50"
              show-word-limit
            />
          </el-form-item>

          <!-- 个人简介 -->
          <el-form-item label="简介">
            <el-input
              v-model="editForm.bio"
              type="textarea"
              :rows="3"
              placeholder="介绍一下自己..."
              maxlength="200"
              show-word-limit
            />
          </el-form-item>
        </el-form>

        <template #footer>
          <el-button @click="editDialogVisible = false">取消</el-button>
          <el-button type="primary" :loading="saving" @click="handleSaveProfile">
            保存
          </el-button>
        </template>
      </el-dialog>
    </div>
  </MainLayout>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '@/stores/user'
import { getPostListByAuthor } from '@/api/post'
import { updateProfile } from '@/api/user'
import { uploadImage } from '@/api/upload'
import MainLayout from '@/components/MainLayout.vue'
import PostCard from '@/components/PostCard.vue'
import { ElMessage } from 'element-plus'
import { formatTime } from '@/utils/format'
import { EditPen, Edit, Upload } from '@element-plus/icons-vue'

const BASE_URL = import.meta.env.VITE_API_BASE_URL || ''

const router = useRouter()
const userStore = useUserStore()

const userInfo = computed(() => userStore.userInfo)

// 头像完整 URL（后端返回相对路径时拼接 base）
const avatarUrl = computed(() => {
  const src = userInfo.value?.avatar
  if (!src) return ''
  if (src.startsWith('http')) return src
  return BASE_URL + src
})

// 帖子列表
const loading = ref(false)
const posts = ref([])
const pageNum = ref(1)
const pageSize = ref(10)
const total = ref(0)

// 编辑弹窗
const editDialogVisible = ref(false)
const editFormRef = ref(null)
const saving = ref(false)
const avatarUploading = ref(false)

const editForm = ref({
  nickname: '',
  bio: '',
  avatar: '',
  avatarPreview: ''
})

const editRules = {
  nickname: [
    { required: true, message: '昵称不能为空', trigger: 'blur' },
    { min: 1, max: 50, message: '昵称不超过 50 个字符', trigger: 'blur' }
  ]
}

const refreshPage = () => {
  window.location.reload()
}

onMounted(() => {
  fetchMyPosts()
})

const fetchMyPosts = async () => {
  if (!userInfo.value?.id) return

  loading.value = true
  try {
    const params = {
      pageNum: pageNum.value,
      pageSize: pageSize.value
    }
    const res = await getPostListByAuthor(userInfo.value.id, params)
    if (res.code === 200 && res.data) {
      posts.value = res.data.records || []
      total.value = res.data.total || 0
    }
  } catch (error) {
    console.error('获取我的帖子失败：', error)
    ElMessage.error('获取我的帖子失败')
  } finally {
    loading.value = false
  }
}

const handlePageChange = (page) => {
  pageNum.value = page
  fetchMyPosts()
}

const handleSizeChange = (size) => {
  pageSize.value = size
  pageNum.value = 1
  fetchMyPosts()
}

const goToCreate = () => {
  router.push('/post/create')
}

const openEditDialog = () => {
  editForm.value = {
    nickname: userInfo.value?.nickname || '',
    bio: userInfo.value?.bio || '',
    avatar: userInfo.value?.avatar || '',
    avatarPreview: ''
  }
  editDialogVisible.value = true
}

const resetEditForm = () => {
  editForm.value = { nickname: '', bio: '', avatar: '', avatarPreview: '' }
  editFormRef.value?.clearValidate()
}

// 头像选择后先上传，拿到 URL 后存入表单，等提交时再保存
const handleAvatarUpload = async (file) => {
  if (file.size > 5 * 1024 * 1024) {
    ElMessage.error('图片大小不能超过 5MB')
    return false
  }

  avatarUploading.value = true
  try {
    const res = await uploadImage(file)
    if (res.code === 200 && res.data) {
      editForm.value.avatar = res.data
      editForm.value.avatarPreview = BASE_URL + res.data
      ElMessage.success('头像上传成功，点击保存后生效')
    } else {
      ElMessage.error(res.message || '头像上传失败')
    }
  } catch (e) {
    ElMessage.error('头像上传失败，请重试')
  } finally {
    avatarUploading.value = false
  }
  return false  // 阻止 el-upload 默认提交
}

const handleSaveProfile = async () => {
  if (!editFormRef.value) return
  await editFormRef.value.validate(async (valid) => {
    if (!valid) return

    saving.value = true
    try {
      const payload = {
        nickname: editForm.value.nickname,
        bio: editForm.value.bio,
        avatar: editForm.value.avatar || undefined
      }
      const res = await updateProfile(payload)
      if (res.code === 200 && res.data) {
        // 更新本地 store 和 localStorage
        await userStore.fetchUserInfo()
        ElMessage.success('资料已更新')
        editDialogVisible.value = false
        refreshPage()
      } else {
        ElMessage.error(res.message || '更新失败')
      }
    } catch (e) {
      ElMessage.error('更新失败，请重试')
    } finally {
      saving.value = false
    }
  })
}
</script>

<style scoped>
.my-profile-page {
  max-width: 1200px;
  margin: 0 auto;
}

.profile-card,
.posts-card {
  border-radius: 8px;
  margin-bottom: 20px;
}

.profile-header {
  text-align: center;
  padding: 20px 0;
}

.profile-name {
  font-size: 20px;
  font-weight: 600;
  color: #303133;
  margin: 16px 0 4px;
}

.profile-username {
  color: #909399;
  font-size: 14px;
  margin-bottom: 8px;
}

.profile-info {
  margin-top: 24px;
}

.info-item {
  display: flex;
  flex-direction: column;
  gap: 4px;
  padding: 12px 0;
  border-bottom: 1px solid #f0f0f0;
}

.info-item:last-child {
  border-bottom: none;
}

.info-label {
  font-size: 13px;
  color: #909399;
}

.info-value {
  font-size: 14px;
  color: #303133;
  word-break: break-word;
}

.profile-actions {
  margin-top: 20px;
  text-align: center;
}

.profile-actions :deep(.el-button),
.profile-actions :deep(.el-button span) {
  color: #fff;
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.header-title {
  font-size: 16px;
  font-weight: 600;
  color: #303133;
}

.post-list {
  min-height: 400px;
}

.pagination {
  display: flex;
  justify-content: center;
  margin-top: 24px;
  padding-top: 24px;
  border-top: 1px solid #e4e7ed;
}

.avatar-upload-area {
  display: flex;
  align-items: center;
  gap: 16px;
}

.preview-avatar {
  flex-shrink: 0;
}

.upload-hint {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.upload-tip {
  font-size: 12px;
  color: #909399;
  margin: 0;
}

.edit-profile-dialog :deep(.el-dialog__title),
.edit-profile-dialog :deep(.el-form-item__label),
.edit-profile-dialog :deep(.el-input__inner),
.edit-profile-dialog :deep(.el-textarea__inner),
.edit-profile-dialog :deep(.el-input__count-inner),
.edit-profile-dialog :deep(.el-input__count) {
  color: #fff;
}

.edit-profile-dialog :deep(.el-dialog) {
  background: rgba(19, 35, 58, 0.96);
}

.edit-profile-dialog :deep(.el-input__wrapper),
.edit-profile-dialog :deep(.el-textarea__inner) {
  background: rgba(255, 255, 255, 0.08);
}

.edit-profile-dialog :deep(.el-dialog__headerbtn .el-dialog__close) {
  color: #fff;
}

@media (max-width: 768px) {
  .my-profile-page :deep(.el-col) {
    margin-bottom: 20px;
  }
}
</style>
