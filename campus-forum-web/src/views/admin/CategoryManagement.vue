<template>
  <div class="category-management">
    <el-card>
      <!-- 操作栏 -->
      <div class="action-bar">
        <el-button type="primary" @click="handleCreate">
          <el-icon><Plus /></el-icon>
          新建板块
        </el-button>
        <el-button type="success" :disabled="!sortChanged" @click="handleSaveSort">
          保存排序
        </el-button>
        <span class="drag-tip">拖拽表格行可调整顺序</span>
        <el-button @click="fetchCategories">
          <el-icon><Refresh /></el-icon>
          刷新
        </el-button>
      </div>

      <!-- 板块表格 -->
      <el-table
        ref="categoryTableRef"
        v-loading="loading"
        :data="categories"
        style="width: 100%"
        stripe
        row-key="id"
      >
        <el-table-column label="序号" width="80">
          <template #default="{ $index }">
            {{ $index + 1 }}
          </template>
        </el-table-column>

        <el-table-column prop="name" label="名称" width="150" />

        <el-table-column prop="description" label="描述" min-width="200" />

        <el-table-column label="排序值" width="100">
          <template #default="{ row }">
            {{ row.sortOrder }}
          </template>
        </el-table-column>

        <el-table-column label="操作" width="180" fixed="right">
          <template #default="{ row }">
            <el-button
              type="primary"
              size="small"
              @click="handleEdit(row)"
            >
              编辑
            </el-button>
            <el-button
              type="danger"
              size="small"
              @click="handleDelete(row)"
            >
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 新建/编辑对话框 -->
    <el-dialog
      v-model="dialogVisible"
      :title="dialogTitle"
      width="600px"
      :close-on-click-modal="false"
    >
      <el-form
        ref="formRef"
        :model="formData"
        :rules="formRules"
        label-width="80px"
      >
        <el-form-item label="名称" prop="name">
          <el-input v-model="formData.name" placeholder="请输入板块名称" />
        </el-form-item>

        <el-form-item label="描述" prop="description">
          <el-input
            v-model="formData.description"
            type="textarea"
            :rows="3"
            placeholder="请输入板块描述"
          />
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="dialogVisible = false">取消</el-button>
        <el-button
          type="primary"
          :loading="submitLoading"
          @click="handleSubmit"
        >
          确定
        </el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted, onBeforeUnmount, nextTick } from 'vue'
import Sortable from 'sortablejs'
import { getCategoryList } from '@/api/category'
import { createCategory, updateCategory, deleteCategory } from '@/api/admin'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus, Refresh } from '@element-plus/icons-vue'

const loading = ref(false)
const categories = ref([])
const originalOrder = ref([])

const dialogVisible = ref(false)
const dialogMode = ref('create') // 'create' | 'edit'
const submitLoading = ref(false)
const formRef = ref(null)
const categoryTableRef = ref(null)
let sortableInstance = null

const formData = reactive({
  id: null,
  name: '',
  description: ''
})

const formRules = {
  name: [
    { required: true, message: '请输入板块名称', trigger: 'blur' },
    { min: 2, max: 100, message: '名称长度在 2 到 100 个字符', trigger: 'blur' }
  ]
}

const dialogTitle = computed(() => {
  return dialogMode.value === 'create' ? '新建板块' : '编辑板块'
})

const refreshPage = () => {
  window.location.reload()
}

const sortChanged = computed(() => {
  if (categories.value.length !== originalOrder.value.length) return false
  return categories.value.some((item, idx) => item.id !== originalOrder.value[idx])
})

onMounted(() => {
  fetchCategories()
})

onBeforeUnmount(() => {
  destroySortable()
})

const fetchCategories = async () => {
  loading.value = true
  try {
    const res = await getCategoryList()
    if (res.code === 200 && res.data) {
      categories.value = res.data
      originalOrder.value = res.data.map(item => item.id)
      await nextTick()
      initSortable()
    }
  } catch (error) {
    console.error('获取板块列表失败：', error)
    ElMessage.error('获取板块列表失败')
  } finally {
    loading.value = false
  }
}

const handleCreate = () => {
  dialogMode.value = 'create'
  resetForm()
  dialogVisible.value = true
}

const handleEdit = (row) => {
  dialogMode.value = 'edit'
  formData.id = row.id
  formData.name = row.name
  formData.description = row.description || ''
  dialogVisible.value = true
}

const handleDelete = (row) => {
  ElMessageBox.confirm(`确定要删除板块 "${row.name}" 吗？删除后该板块下的帖子将无法访问。`, '警告', {
    confirmButtonText: '确定',
    cancelButtonText: '取消',
    type: 'warning'
  }).then(async () => {
    try {
      const res = await deleteCategory(row.id)
      if (res.code === 200) {
        ElMessage.success('删除成功')
        refreshPage()
      }
    } catch (error) {
      console.error('删除失败：', error)
      ElMessage.error(error.message || '删除失败')
    }
  }).catch(() => {})
}

const handleSubmit = async () => {
  if (!formRef.value) return

  await formRef.value.validate(async (valid) => {
    if (valid) {
      submitLoading.value = true
      try {
        const data = {
          name: formData.name,
          description: formData.description
        }

        let res
        if (dialogMode.value === 'create') {
          res = await createCategory(data)
        } else {
          res = await updateCategory(formData.id, data)
        }

        if (res.code === 200) {
          ElMessage.success(dialogMode.value === 'create' ? '创建成功' : '更新成功')
          dialogVisible.value = false
          refreshPage()
        }
      } catch (error) {
        console.error('操作失败：', error)
        ElMessage.error(error.message || '操作失败')
      } finally {
        submitLoading.value = false
      }
    }
  })
}

const resetForm = () => {
  formData.id = null
  formData.name = ''
  formData.description = ''
  if (formRef.value) {
    formRef.value.resetFields()
  }
}

const initSortable = () => {
  destroySortable()
  const tableBody = categoryTableRef.value?.$el?.querySelector('.el-table__body-wrapper tbody')
  if (!tableBody) return
  sortableInstance = Sortable.create(tableBody, {
    animation: 180,
    ghostClass: 'drag-ghost',
    chosenClass: 'drag-chosen',
    onEnd: ({ oldIndex, newIndex }) => {
      if (oldIndex == null || newIndex == null || oldIndex === newIndex) return
      const list = [...categories.value]
      const movedRow = list.splice(oldIndex, 1)[0]
      list.splice(newIndex, 0, movedRow)
      categories.value = list
    }
  })
}

const destroySortable = () => {
  if (sortableInstance) {
    sortableInstance.destroy()
    sortableInstance = null
  }
}

const handleSaveSort = async () => {
  if (!sortChanged.value) {
    ElMessage.info('当前排序未变化')
    return
  }
  loading.value = true
  try {
    await Promise.all(
      categories.value.map((item, index) =>
        updateCategory(item.id, { sortOrder: index + 1 })
      )
    )
    ElMessage.success('排序已保存')
    refreshPage()
  } catch (error) {
    console.error('保存排序失败：', error)
    ElMessage.error(error.message || '保存排序失败')
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.category-management {
  width: 100%;
}

.action-bar {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 20px;
}

.drag-tip {
  color: #909399;
  font-size: 13px;
}

.category-management :deep(.el-table__row) {
  cursor: move;
}

.category-management :deep(.drag-ghost) {
  opacity: 0.45;
}
</style>

