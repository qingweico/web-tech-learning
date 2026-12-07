<template>
  <div class="app-container" :class="{ 'theme-dark': isDarkMode, 'sidebar-collapsed': isSidebarCollapsed }">


    <!-- 侧边栏 -->
    <Sidebar
      :sidebarWidth="sidebarWidth"
      :chatList="chatList"
      :currentChatId="currentChatId"
      :loading="isLoading"
      :isSidebarCollapsed="isSidebarCollapsed"
      @new-chat="createNewChat"
      @select-chat="selectChat"
      @toggle-sidebar="toggleSidebar"
    />

    <!-- 主内容区 -->
    <div class="main-content">
      <ChatManager v-if="currentChat" />
    </div>

    <!-- 鼠标拖动调整侧边栏宽度 -->
    <div
      class="resize-handle"
      @mousedown="startResize"
      :style="{ left: `${sidebarWidth}px` }"
    ></div>
  </div>
</template>

<script>
import { mapState, mapMutations } from 'vuex'

import Sidebar from '../components/Sidebar.vue'
import ChatManager from '../components/ChatManager.vue'

export default {
  name: 'MainLayout',
  components: {
    Sidebar,
    ChatManager
  },
  data() {
    return {
      sidebarWidth: 270,
      isResizing: false,
      initialX: 0,
      initialWidth: 0,

      isSidebarCollapsed: false
    }
  },
  computed: {
    ...mapState({
      chatList: state => state.chat.chatList,
      currentChatId: state => state.chat.currentChatId,
      currentChat: state => state.chat.currentChat,
      isLoading: state => false,
      settings: state => state.settings
    }),
    isDarkMode() {
      return this.settings.theme === 'dark';
    }
  },
  methods: {
    ...mapMutations({
      setChatList: 'chat/setChatList',
      setCurrentChatId: 'chat/setCurrentChatId',
      updateCurrentChat: 'chat/updateCurrentChat',
      updateSettings: 'settings/updateSettings'
    }),
    // 创建新对话
    createNewChat() {
      const newChat = {
        id: this._generateUUID(),
        title: '新对话',
        created_at: new Date().toISOString(),
        updated_at: new Date().toISOString(),
        question_list: [],
        selected_model: this.settings.selectedModel
      };

      // 直接更新当前对话，不添加到对话列表
      this.updateCurrentChat(newChat);

      // 设置当前对话ID
      this.setCurrentChatId(newChat.id);
    },

    // 选择对话
    selectChat(chatId) {
      if (chatId === this.currentChatId) return;

      try {
        this.setCurrentChatId(chatId);
        // 从列表中找到对应的对话
        const selectedChat = this.chatList.find(chat => chat.id === chatId);
        if (selectedChat) {
          this.updateCurrentChat(selectedChat);
        }
      } catch (error) {
        this.$message.error('加载对话失败');
      }
    },

    // 生成UUID
    _generateUUID() {
      return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
        const r = Math.random() * 16 | 0;
        const v = c === 'x' ? r : (r & 0x3 | 0x8);
        return v.toString(16);
      });
    },

    // 侧边栏宽度调整相关方法
    startResize(e) {
      this.isResizing = true;
      this.initialX = e.clientX;
      this.initialWidth = this.sidebarWidth;

      document.addEventListener('mousemove', this.resize);
      document.addEventListener('mouseup', this.stopResize);
    },

    resize(e) {
      if (this.isResizing) {
        const newWidth = this.initialWidth + (e.clientX - this.initialX);
        // 限制最小宽度为200px，最大宽度为屏幕的40%
        if (newWidth >= 200 && newWidth <= window.innerWidth * 0.4) {
          this.sidebarWidth = newWidth;
        }
      }
    },

    stopResize() {
      this.isResizing = false;
      document.removeEventListener('mousemove', this.resize);
      document.removeEventListener('mouseup', this.stopResize);
    },

    // 切换侧边栏折叠状态
    toggleSidebar() {
      this.isSidebarCollapsed = !this.isSidebarCollapsed;
    },

    // 清除文件缓存信息
    clearFileCache() {
      console.log('清除文件缓存信息');
      // 清除localStorage中所有可能存在的文件信息
      localStorage.removeItem('uploadedFileName');
      localStorage.removeItem('uploadedFileID');
      localStorage.removeItem('uploadedFile');

      // 如果正在会话中，也清除当前会话中的文件信息
      if (this.currentChat && this.currentChat.question_list) {
        const updatedChat = { ...this.currentChat };
        updatedChat.question_list = updatedChat.question_list.map(qa => {
          // 清除所有问题的附件信息，无论是否有回答
          if (qa.attachments && qa.attachments.length > 0) {
            return { ...qa, attachments: [] };
          }
          return qa;
        });
        this.updateCurrentChat(updatedChat);
      }
    },


  },
  // 组件挂载时初始化
  mounted() {
    // 创建一个空的对话列表
    if (!this.chatList) {
      this.setChatList([]);
    }

    // 如果有对话，默认选中第一个
    if (this.chatList && this.chatList.length > 0 && !this.currentChatId) {
      this.selectChat(this.chatList[0].id);
    }

    // 清除可能存在的文件信息缓存
    this.clearFileCache();

    // 监听窗口大小变化，确保侧边栏宽度不超过限制
    window.addEventListener('resize', () => {
      if (this.sidebarWidth > window.innerWidth * 0.4) {
        this.sidebarWidth = window.innerWidth * 0.4;
      }
    });

    // 添加页面刷新/关闭事件监听
    window.addEventListener('beforeunload', this.clearFileCache);


  },

  // 组件销毁前清理事件监听
  beforeDestroy() {
    window.removeEventListener('beforeunload', this.clearFileCache);


  }
}
</script>

<style lang="scss">
:root {
  --bg-primary: #ffffff;
  --bg-secondary: #f5f5f5;
  --border-color: #e8e8e8;
  --text-primary: #333333;
  --text-secondary: #666666;
  --text-tertiary: #999999;
  --hover-bg: #e8e8e8;
  --active-bg: #e6f7ff;
  --active-border: #1890ff;
  --qa-bg: #f5f5f5;
  --answer-shadow: rgba(0, 0, 0, 0.1);
  --sidebar-width-collapsed: 30px; /* 折叠后的侧边栏宽度改为更小 */
  --sidebar-transition: all 0.3s ease; /* 侧边栏动画过渡效果 */
}

.theme-dark {
  --bg-primary: #1a1a1a;
  --bg-secondary: #2a2a2a;
  --border-color: #333333;
  --text-primary: #ffffff;
  --text-secondary: #cccccc;
  --text-tertiary: #999999;
  --hover-bg: #333333;
  --active-bg: #0d2a3f;
  --active-border: #177ddc;
  --qa-bg: #2a2a2a;
  --answer-shadow: rgba(0, 0, 0, 0.3);
}

.app-container {
  display: flex;
  height: 100vh;
  background-color: var(--bg-primary);
  color: var(--text-primary);

  /* 折叠状态下的样式 */
  &.sidebar-collapsed {
    .sidebar {
      width: var(--sidebar-width-collapsed) !important;
    }

    .resize-handle {
      left: var(--sidebar-width-collapsed) !important;
    }
  }

  .main-content {
    flex: 1;
    display: flex;
    flex-direction: column;
    background: var(--bg-primary);
  }

  .resize-handle {
          position: absolute;
    top: 0;
    width: 4px;
    height: 100%;
    cursor: col-resize;
    background-color: transparent;
    transition: background-color 0.2s;
    z-index: 10;

    &:hover, &:active {
      background-color: var(--active-border);
    }
  }
}

@keyframes pulse {
  0% {
    opacity: 1;
    opacity: 1;
  }
  50% {
    opacity: 0.5;
  }
  100% {
    opacity: 1;
  }
}


</style>

