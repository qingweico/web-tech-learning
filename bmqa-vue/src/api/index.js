import axios from 'axios'
export const API_BASE_URL = (process.env.VUE_APP_API_URL || '').replace(/\/$/, '')
export const DOC_UPLOAD_URL = API_BASE_URL + '/api/doc/upload'
export const GET_MODELS_URL = API_BASE_URL + '/api/docQA/models'
export const CHAT_SUBMIT_URL = API_BASE_URL + '/api/docQA/chat'

export const CHAT_DOCQA_STOP_URL = API_BASE_URL + '/api/docQA/stop'

export const CHAT_STOP_URL = API_BASE_URL + '/api/chat/stream/close'
export const SAVE_HISTORY = API_BASE_URL + '/api/history/save'

// 获取对话列表
export const GET_DIALOG_LIST_URL = API_BASE_URL + '/api/history/dialogs'
// 获取对话详情
export const GET_DIALOG_DETAIL_URL = API_BASE_URL + '/api/history/dialog/detail'
// 删除单个对话窗口里的一条问答信息
export const DELETE_DIALOG_Meg = API_BASE_URL + '/api/history/deleteMsg'
// 删除左侧侧边栏一条对话
export const DELETE_DIALOG = API_BASE_URL + '/api/history/deleteDialog'
// 重命名左侧侧边栏的一条记录
export const RENAME_DIALOG = API_BASE_URL + '/api/history/renameDialog'
// 点赞
export const LIKE_DIALOG = API_BASE_URL + '/api/feedback/liked'
// 点踩
export const DISLIKED_DIALOG = API_BASE_URL + '/api/feedback/disliked'

export const GET_MAX_QA_INDEX_URL = API_BASE_URL + '/api/history/max_qaIndex'

// 路由配置 - 前端页面路由
export const PDF_TO_WORD_URL = process.env.VUE_APP_PDF_TO_WORD


// 创建axios实例
const api = axios.create({
    timeout: 30000,
    headers: {
        'Content-Type': 'application/json'
    }
})

// 请求拦截器
api.interceptors.request.use(
    config => {
        // 在这里可以添加token等认证信息
        return config
    },
    error => {
        return Promise.reject(error)
    }
)

// 响应拦截器
api.interceptors.response.use(
    response => {
        // 直接返回响应数据
        return response.data
    },
    error => {
        console.error('请求错误:', error)
        return Promise.reject(error)
    }
)

export default api



