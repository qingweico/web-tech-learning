<template>
  <nav class="sidebar" :class="{ 'collapsed': isSidebarCollapsed }">
    <!-- 添加侧边栏折叠/展开按钮 -->
    <div class="sidebar-toggle" @click="toggleSidebar">
      <i :class="isSidebarCollapsed ? 'el-icon-d-arrow-right' : 'el-icon-d-arrow-left'"></i>
    </div>

    <!-- 非折叠状态下显示所有内容 -->
    <template v-if="!isSidebarCollapsed">
      <div class="nav-top">
        <!-- 调整标题和提示语，添加logo -->
        <div class="sidebar-header">
          <div class="logo-title-container">
            <img src="../assets/styles/logo.png" alt="蓝壮壮" class="app-logo">
            <h1 class="app-title">bmqa</h1>
          </div>
          <p class="app-subtitle">常熟银行私有化问答大模型</p>
        </div>

        <el-button type="primary" class="new-chat-btn" @click="startNewChat">
          <i class="el-icon-chat-dot-round"></i> 开启新对话
        </el-button>

        <!-- 功能导航 -->
        <div class="function-nav">
          <el-button type="info" class="function-btn" @click="goToPdfToWord">
            <i class="el-icon-document"></i> PDF转Word
          </el-button>
        </div>

        <!-- 对话列表 -->
        <div class="chat-list">
          <div class="chat-list-header">
            <h3 class="chat-list-title">历史记录</h3>
          </div>
          <div v-for="(group, index) in groupedChats"
               :key="'group-' + index"
               class="chat-group">
            <div v-for="chat in group.chats"
                 :key="chat.dialog_id"
                 class="chat-item"
                 :class="{ active: isActive(chat) }"
                 @click="selectChat(chat)">
              <div class="chat-logo">
                <i class="el-icon-chat-dot-round"></i>
              </div>
              <div class="chat-content">
                <div class="chat-title">{{ chat.title || '未命名对话' }}</div>
                <div class="chat-time">{{ formatTime(chat.created_at) }}</div>
              </div>
              <div class="chat-actions">
                <el-dropdown trigger="click" @command="handleCommand($event, chat)">
                  <span class="el-dropdown-link">
                    <i class="el-icon-more"></i>
                  </span>
                  <el-dropdown-menu slot="dropdown">
                    <el-dropdown-item command="rename">重命名</el-dropdown-item>
                    <el-dropdown-item command="delete" divided>删除</el-dropdown-item>
                  </el-dropdown-menu>
                </el-dropdown>
              </div>
            </div>
          </div>
          <div v-if="loading" class="loading-item">
            <i class="el-icon-loading"></i> 加载中...
          </div>
          <div v-if="chatList.length === 0 && !loading" class="empty-list">
            暂无对话记录
          </div>
        </div>
      </div>
      <!-- 设置按钮已移除 -->
    </template>

    <!-- 重命名对话框 -->
    <el-dialog
        title="重命名对话"
        :visible.sync="renameDialogVisible"
        width="30%"
        :close-on-click-modal="false">
      <el-input v-model="newTitle" placeholder="请输入新的对话名称"></el-input>
      <span slot="footer" class="dialog-footer">
        <el-button @click="renameDialogVisible = false">取 消</el-button>
        <el-button type="primary" @click="confirmRename">确 定</el-button>
      </span>
    </el-dialog>

    <!-- 设置对话框已移除 -->
  </nav>
</template>

<script>
import { mapState, mapActions } from 'vuex'
import { RENAME_DIALOG, DELETE_DIALOG, PDF_TO_WORD_URL } from '@/api'

export default {
  name: 'SideNavbar',
  components: {
  },
  props: {
    currentChatId: {
      type: String,
      default: null
    },
    chatList: {
      type: Array,
      default: () => []
    },
    loading: {
      type: Boolean,
      default: false
    },
    isSidebarCollapsed: {
      type: Boolean,
      default: false
    }
  },
  data() {
    return {
      renameDialogVisible: false,
      newTitle: '',
      selectedChat: null
    }
  },
  computed: {
    ...mapState({
      currentChat: state => state.chat.currentChat || {}
    }),
    groupedChats() {
      // 不再按时间分组，所有对话都放在一个组中
      return [
        {
          title: '',
          chats: [...this.chatList].sort((a, b) => new Date(b.created_at) - new Date(a.created_at))
        }
      ];
    }
  },
  methods: {
    ...mapActions('chat', ['fetchDialogList', 'createNewChat', 'fetchDialogDetail']),

    // 格式化时间
    formatTime(timestamp) {
      if (!timestamp) return '';
      const date = new Date(timestamp);
      return date.toLocaleDateString('zh-CN', {
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit'
      });
    },

    // 选择对话
    async selectChat(chat) {
      try {
        // 检查可能的 ID 字段
        const dialogId = chat.dialog_id || chat.id || chat.dialogId;
        // console.log('找到的对话ID:', dialogId);

        // 确保 chat 对象和 dialog_id 存在
        if (!chat || !dialogId) {
          console.error('无效的对话对象或ID:', {
            chat,
            dialogId,
            hasDialogId: !!chat?.dialog_id,
            hasId: !!chat?.id,
            hasDialogIdAlt: !!chat?.dialogId
          });
          this.$message.error('无效的对话ID');
          return;
        }

        // console.log('正在加载对话详情，dialogId:', dialogId);

        // 调用 fetchDialogDetail 时确保传递正确的参数格式
        await this.fetchDialogDetail({
          dialogId: dialogId
        });

        this.$emit('select-chat', dialogId);
      } catch (error) {
        console.error('加载对话详情失败:', error);
        this.$message.error('加载对话详情失败');
      }
    },

    // 判断是否是当前选中的对话
    isActive(chat) {
      if (!chat) return false;
      const dialogId = chat.dialog_id || chat.id || chat.dialogId;
      return dialogId === this.currentChatId;
    },

    // 开始新对话
    async startNewChat() {
      try {
        await this.createNewChat();
      } catch (error) {
        console.error('创建新对话失败:', error);
        this.$message.error('创建新对话失败');
      }
    },

    // 设置功能已移除

    // 切换侧边栏
    toggleSidebar() {
      this.$emit('toggle-sidebar');
    },

    // 通用跳转方法 - 根据URL类型选择跳转方式
    navigateTo(url) {
      if (url.startsWith('http://') || url.startsWith('https://')) {
        // 外部网站，使用window.open
        window.open(url, '_blank');
      } else {
        // 内部路由，使用Vue Router
        this.$router.push(url);
      }
    },

    goToPdfToWord() {
      if (!PDF_TO_WORD_URL) {
        this.$message.warning('未配置 PDF 转 Word 地址');
        return;
      }
      this.navigateTo(PDF_TO_WORD_URL);
    },

    // 处理下拉菜单命令
    handleCommand(command, chat) {
      this.selectedChat = chat;
      if (command === 'rename') {
        this.newTitle = chat.title;
        this.renameDialogVisible = true;
      } else if (command === 'delete') {
        this.$confirm('确定要删除这个对话吗？', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(() => {
          this.deleteChat(chat);
        }).catch(() => {});
      }
    },

    // 确认重命名
    async confirmRename() {
      if (!this.selectedChat || !this.newTitle.trim()) {
        this.$message.warning('请输入有效的对话名称');
        return;
      }

      try {
        // 获取对话ID
        const dialogId = this.selectedChat.dialog_id || this.selectedChat.id || this.selectedChat.dialogId;
        if (!dialogId) {
          console.error('无效的对话ID:', this.selectedChat);
          this.$message.error('无效的对话ID');
          return;
        }

        const params = new URLSearchParams({
          dialogId,
          title: this.newTitle.trim()
        })

        const url = `${RENAME_DIALOG}?${params.toString()}`

        const response = await fetch(url, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          }
        });

        const result = await response.json();
        if (result.msg === 'success') {
          this.$message.success('重命名成功');
          // 更新本地对话列表
          this.selectedChat.title = this.newTitle.trim();
          this.renameDialogVisible = false;
          // 刷新对话列表
          await this.fetchDialogList();
        } else {
          this.$message.error('重命名失败');
        }
      } catch (error) {
        console.error('重命名对话失败:', error);
        this.$message.error('重命名失败');
      }
    },

    // 删除对话
    async deleteChat(chat) {
      try {
        // 获取对话ID
        const dialogId = chat.dialog_id || chat.id || chat.dialogId;
        if (!dialogId) {
          console.error('无效的对话ID:', chat);
          this.$message.error('无效的对话ID');
          return;
        }

        const params = new URLSearchParams({
          dialogId
        })

        const url = `${DELETE_DIALOG}?${params.toString()}`

        const response = await fetch(url, {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          }
        });

        const result = await response.json();
        if (result.msg === 'success') {
          this.$message.success('删除成功');
          // 如果删除的是当前对话，创建新对话
          if (this.isActive(chat)) {
            await this.createNewChat();
          }
          // 刷新对话列表
          await this.fetchDialogList();
        } else {
          this.$message.error('删除失败');
        }
      } catch (error) {
        console.error('删除对话失败:', error);
        this.$message.error('删除失败');
      }
    }
  },
  async created() {
    try {
      await this.fetchDialogList();
    } catch (error) {
      this.$message.error('加载历史记录失败');
    }
  }
}
</script>

<style lang="scss" scoped>
.sidebar {
  width: 260px;
  height: 100vh;
  background-color: #F9FBFF;
  transition: width 0.3s ease;
  position: relative;
  font-family: "Microsoft YaHei", "微软雅黑", sans-serif; /* 添加微软雅黑字体 */
  letter-spacing: 0.8px; /* 增加字符间距 */

  &.collapsed {
    width: 60px !important;
  }

  .sidebar-toggle {
    position: absolute;
    right: -12px;
    top: 20px;
    width: 24px;
    height: 24px;
    background: #F9FBFF;
    border: 1px solid #E5E7EB;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    z-index: 1;
    transition: all 0.3s ease;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);

    i {
      font-size: 12px;
      color: #4D6BFE;
      transition: transform 0.3s ease;
    }

    &:hover {
      background: #DBEAFE;
      border-color: #4D6BFE;
      transform: scale(1.05);
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    }

    &:active {
      transform: scale(0.95);
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
    }
  }

  .nav-top {
    height: calc(100% - 60px);
    display: flex;
    flex-direction: column;
    // padding: 20px;
    padding-left: 20px;
    padding-top: 20px;

    .sidebar-header {
      margin-bottom: 20px;

      .logo-title-container {
        display: flex;
        align-items: center;
        margin-bottom: 8px;

        .app-logo {
          width: 45px;
          height: 45px;
          margin-right: 8px;
        }

        .app-title {
          font-size: 20px;
          font-weight: 600;
          color: var(--text-primary);
          margin: 0;
        }
      }

      .app-subtitle {
        font-size: 14px;
        color: var(--text-secondary);
        margin: 0;
      }
    }

    .new-chat-btn {
      margin-bottom: 8px;
      background-color: #DBEAFE !important;
      border-color: #DBEAFE !important;
      color: #4D6BFE !important;
      font-weight: 500;
      height: 40px;
      width: 220px;
      border-radius: 8px;
      transition: all 0.3s ease;
      justify-content: flex-start;
      text-align: left;
      padding-left: 16px;

      &:hover {
        background-color: #BFDBFE !important;
        border-color: #BFDBFE !important;
        transform: translateY(-1px);
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
      }

      &:active {
        transform: translateY(0);
        box-shadow: none;
      }

      i {
        font-size: 16px;
        margin-right: 6px;
      }
    }

    .function-nav {
      margin-bottom: 20px;

      .function-btn {
        width: 220px;
        height: 36px;
        margin-bottom: 8px;
        margin-left: 0px;
        background-color: #f8f9fa !important;
        border: none !important;
        color: #495057 !important;
        font-weight: 500;
        transition: all 0.3s ease;
        justify-content: flex-start;
        text-align: left;
        padding-left: 16px;

        &:hover {
          background-color: #e9ecef !important;
          border: none !important;
          transform: translateY(-1px);
          border-radius: 8px;
          box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        }

        &:active {
          transform: translateY(0);
          border-radius: 8px;
          box-shadow: none;
        }

        i {
          font-size: 14px;
          margin-right: 6px;
        }
      }
    }

    .chat-list {
      flex: 1;
      overflow-y: auto;

      .chat-list-header {
        margin-bottom: 16px;

        .chat-list-title {
          font-size: 13px;
          font-weight: 500;
          color: #a1a3a5;
          margin: 0;
          padding: 0 8px;
        }
      }

      /* 自定义滚动条样式 */
      &::-webkit-scrollbar {
        width: 6px;
      }

      &::-webkit-scrollbar-track {
        background: transparent;
      }

      &::-webkit-scrollbar-thumb {
        background: rgba(0, 0, 0, 0.1);
        border-radius: 3px;

        &:hover {
          background: rgba(0, 0, 0, 0.2);
        }
      }

      /* Firefox滚动条样式 */
      scrollbar-width: thin;
      scrollbar-color: rgba(0, 0, 0, 0.1) transparent;

      .chat-group {
        margin-bottom: 16px;

        .group-title {
          padding: 8px;
          color: var(--text-primary);
          font-size: 12px;
          font-weight: 500;
          display: flex;
          align-items: center;
          gap: 6px;
          margin-bottom: 4px;

          i {
            font-size: 14px;
            color: var(--text-tertiary);
          }
        }

        .chat-item {
          display: flex;
          align-items: center;
          padding: 8px;
          border-radius: 4px;
          cursor: pointer;
          transition: all 0.3s ease;
          margin-bottom: 4px;
          border: 1px solid transparent;

          &:hover {
            background: #DBEAFE;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
          }

          // &.active {
          //   background: var(--active-color);
          // }

          .chat-logo {
            width: 20px;
            height: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 8px;
            flex-shrink: 0;

            i {
              font-size: 14px;
              color: var(--text-secondary);
            }
          }

          .chat-content {
            flex: 1;
            min-width: 0;

            .chat-title {
              font-size: 13px;
              color: var(--text-color);
              margin-bottom: 4px;
              white-space: nowrap;
              overflow: hidden;
              text-overflow: ellipsis;
              letter-spacing: 0.5px;
            }

            .chat-time {
              font-size: 12px;
              color: var(--text-secondary);
            }
          }

          .chat-actions {
            opacity: 0;
            transition: opacity 0.3s;

            .el-dropdown-link {
              cursor: pointer;
              color: var(--text-secondary);
              padding: 4px;
              border-radius: 4px;

              &:hover {
                background: var(--hover-color);
              }
            }
          }

          &:hover .chat-actions {
            opacity: 1;
          }
        }
      }

      .loading-item {
        display: flex;
        align-items: center;
        justify-content: center;
        padding: 20px;
        color: var(--text-secondary);
      }

      .empty-list {
        text-align: center;
        padding: 20px;
        color: var(--text-secondary);
      }
    }
  }

  /* 设置按钮样式已移除 */
}
</style>

