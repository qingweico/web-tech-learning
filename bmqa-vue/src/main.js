import Vue from 'vue'
import router from './router'
import store from './store'
import ElementUI from 'element-ui'
import 'element-ui/lib/theme-chalk/index.css'
import './styles/index.scss'
import { marked } from 'marked'

// 导入html2pdf库并添加到window对象
import html2pdf from 'html2pdf.js'
window.html2pdf = html2pdf

// 配置marked
marked.setOptions({
  breaks: true, // 支持GitHub风格的换行
  gfm: true,    // 启用GitHub风格的Markdown
  headerIds: false, // 禁用标题ID生成
  mangle: false,    // 禁用标题ID混淆
  sanitize: false,  // 允许HTML标签
  smartLists: true, // 使用更智能的列表行为
  smartypants: true, // 使用更智能的标点符号
  xhtml: false      // 不使用xhtml
});

// 将marked添加到Vue原型上，使其在所有组件中可用
Vue.prototype.$marked = marked;

Vue.use(ElementUI)
Vue.config.productionTip = false

// 添加全局错误处理
Vue.config.errorHandler = (err, vm, info) => {
  console.error('Vue全局错误:', err);
  console.error('错误位置:', info);

  // 显示友好的错误提示，避免UI崩溃
  if (vm.$message) {
    vm.$message.error('应用发生错误，请刷新页面');
  }

  // 返回false表示错误已处理，防止向上传播
  return false;
};

// 添加未捕获的Promise错误处理
window.addEventListener('unhandledrejection', event => {
  console.error('未捕获的Promise错误:', event.reason);

  // 阻止错误向上冒泡导致应用崩溃
  event.preventDefault();
  event.stopPropagation();

  // 显示友好的错误提示 - 使用Vue实例中的方法
  if (Vue.prototype.$notify) {
    // 判断错误类型，提供更具体的提示
    const errorMessage = event.reason.message || '未知错误';
    const isConnectionError =
      errorMessage.includes('Failed to fetch') ||
      errorMessage.includes('NetworkError') ||
      errorMessage.includes('ERR_CONNECTION_REFUSED');

    if (isConnectionError) {
      Vue.prototype.$notify({
        title: '连接错误',
        message: '与服务器的连接已断开，但您可以继续使用已加载的功能',
        type: 'warning',
        duration: 5000,
        position: 'top-right'
      });
    } else {
      Vue.prototype.$message.error('操作过程中发生错误，但应用将继续运行');
    }
  }

  return false;
});
new Vue({
  router,
  store,
  render: h => h('router-view')
}).$mount('#app')
