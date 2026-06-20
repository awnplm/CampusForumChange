import request from '@/utils/request'

/**
 * 上传图片
 * @param {File} file 图片文件
 * @returns Promise<string> 返回可访问的图片 URL
 */
export function uploadImage(file) {
  const formData = new FormData()
  formData.append('file', file)
  return request({
    url: '/api/upload/image',
    method: 'post',
    data: formData,
    headers: {
      'Content-Type': 'multipart/form-data'
    }
  })
}
