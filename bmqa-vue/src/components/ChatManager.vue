<template>
  <div class="chat-manager">
    <main class="main-content-inner">
      <ChatHeader :currentModel="currentModel" />

      <!-- 问答展示区 -->
      <ChatArea
          :questionList="currentChat.question_list"
          :showReasoning="showReasoning"
          :currentChat="currentChat"
          @delete-qa="handleDeleteQA"
          @submit-feedback="handleSubmitFeedback"
      />

      <!-- 输入控制区 -->
      <InputArea
          :showReasoning="showReasoning"
          :docUploadUrl="DOC_UPLOAD_URL"
          :isSubmitting="isSubmitting"
          :isGenerating="isStreamGenerating"
          :currentGeneratingIndex="currentGeneratingIndex"
          :currentModel="currentModel"
          :availableModels="availableModels"
          @submit="handleSubmit"
          @stop-generating="handleStopGenerating"
          @toggle-thinking-mode="handleToggleThinkingMode"
          @select-model="handleSelectModel"
      />
    </main>

    <!-- 页脚提示 -->
    <footer class="chat-footer">
      <p>内容由 AI生成，请仔细甄别</p>
    </footer>

    <!-- 反馈对话框 -->
    <FeedbackDialog
        :visible.sync="feedbackVisible"
        :currentChat="currentChat"
        :pendingIndex="pendingDeleteIndex"
        @cancel="cancelFeedback"
        @submit="handleSubmitFeedback"
    />

    <!-- 设置对话框已移除 -->
  </div>
</template>

<script>
import { mapState, mapMutations, mapActions } from 'vuex'
import { DOC_UPLOAD_URL } from '@/api'

import ChatHeader from './ChatHeader.vue'
import ChatArea from './ChatArea.vue'
import InputArea from './InputArea.vue'
import FeedbackDialog from './FeedbackDialog.vue'
// SettingsDialog已移除

export default {
  name: 'ChatManager',
  components: {
    ChatHeader,
    ChatArea,
    InputArea,
    FeedbackDialog
  },
  data() {
    return {
      isSubmitting: false,
      feedbackVisible: false,
      pendingDeleteIndex: -1,
      DOC_UPLOAD_URL,
      stoppingIndexes: {} // 记录正在停止的问题索引
    }
  },
  computed: {
    ...mapState({
      currentChat: state => state.chat.currentChat,
      showReasoning: state => state.settings.showReasoning,
      storeSettings: state => state.settings,
      streamingStates: state => state.chat.streamingStates
    }),
    settings() {
      // 使用store中的所有设置
      return {
        selectedModel: this.storeSettings.selectedModel,
        theme: this.storeSettings.theme,
        showReasoning: this.showReasoning
      };
    },
    availableModels() {
      return this.storeSettings.availableModels;
    },
    currentModel() {
      return [this.currentChat.selected_model, this.storeSettings.selectedModel, this.availableModels[0]]
          .find(model => this.availableModels.includes(model)) || '';
    },
    // 计算当前是否有流式生成正在进行
    isStreamGenerating() {
      // 找到第一个正在 streaming 的索引
      const index = this.currentChat.question_list.findIndex((qa, idx) => this.streamingStates[idx] === true);
      return index !== -1;
    },

    // 计算当前正在生成的问答索引
    currentGeneratingIndex() {
      if (!this.currentChat || !this.currentChat.question_list) return -1;
      // 通常是最后一个问题在流式生成，但更严谨的是查找 streamingStates 为 true 的索引
      return this.currentChat.question_list.findIndex((qa, idx) => this.streamingStates[idx] === true);
    }
  },
  methods: {
    ...mapMutations({
      updateCurrentChat: 'chat/updateCurrentChat',
      updateSettings: 'settings/updateSettings'
    }),
    ...mapActions({
      submitQuestion: 'chat/submitQuestion',
      saveFeedback: 'chat/saveFeedback'
    }),

    // 处理消息提交
    async handleSubmit(question, attachments = [], showReasoning = false) {
      if (!this.currentModel) {
        this.$message.warning('未获取到可用模型，请检查后端连接');
        return;
      }

      try {
        this.isSubmitting = true;

        // 重置之前的强制中断状态
        if (this.currentChat && this.currentChat.question_list) {
          // 重置所有问题的强制中断状态
          this.currentChat.question_list.forEach((_, idx) => {
            this.$store.commit('chat/setForcedStop', {
              index: idx,
              isForcedStop: false
            });
          });
        }

        // 使用传递过来的深度思考设置
        const useReasoning = showReasoning;

        // 直接调用store dispatch，错误由全局错误分发器处理
        const result = await this.$store.dispatch('chat/submitQuestion', {
          question,
          attachments,
          showReasoning: useReasoning,
          modelType: this.currentModel
        });

        // 只处理业务逻辑相关的结果，不处理错误显示
        if (!result || !result.success) {
          console.warn('问题提交未成功:', result);
        }
      } catch (error) {
        // 额外的保护层，捕获任何未预期的错误
        console.error('提交问题时发生未处理错误:', error);
        // 错误由全局错误分发器处理，这里不再重复显示
      } finally {
        this.isSubmitting = false;
      }
    },

    // 设置功能已移除

    // 处理深度思考模式切换
    handleToggleThinkingMode() {
      // 确保当前模型支持深度思考
      if (!this.currentModel) return;

      // 切换深度思考模式
      this.updateSettings({
        ...this.storeSettings,
        showReasoning: !this.showReasoning
      });
    },

    // 处理模型选择
    handleSelectModel(model) {
      if (!this.availableModels.includes(model)) return;
      // 更新当前对话的模型设置
      const chatUpdate = {
        ...this.currentChat,
        selected_model: model
      };

      // 更新全局设置
      const newSettings = {
        ...this.storeSettings,
        selectedModel: model
      };

      // 更新当前对话
      this.updateCurrentChat(chatUpdate);

      // 更新全局设置
      this.updateSettings(newSettings);

      console.log('模型已切换到:', model);
    },

    // 处理删除对话
    handleDeleteQA(index) {
      const newList = [...this.currentChat.question_list];
      newList.splice(index, 1);
      this.updateCurrentChat({
        ...this.currentChat,
        question_list: newList
      });
    },

    // 处理反馈相关
    cancelFeedback() {
      this.feedbackVisible = false;
      this.pendingDeleteIndex = -1;
    },

    async handleSubmitFeedback({ feedbackData, qaUpdate }) {
      try {
        // 保存反馈到后端
        await this.saveFeedback(feedbackData);

        // 更新本地对话数据
        const newList = [...this.currentChat.question_list];

        // 根据 pendingDeleteIndex 或 qa_index 找到需要更新的项
        let targetIndex = this.pendingDeleteIndex !== -1
            ? this.pendingDeleteIndex
            : newList.findIndex(item => item.qa_index === feedbackData.qa_index);

        if (targetIndex !== -1) {
          newList[targetIndex] = qaUpdate;
        }

        this.updateCurrentChat({
          ...this.currentChat,
          question_list: newList
        });
      } catch (error) {
        this.$message.error('提交反馈失败');
      } finally {
        this.feedbackVisible = false;
        this.pendingDeleteIndex = -1;
      }
    },

    // 处理停止生成，现在接收 index
    handleStopGenerating(index) {
      // 如果没有提供索引或索引无效，尝试使用 currentGeneratingIndex
      if (index === undefined || index === null || index < 0) {
        index = this.currentGeneratingIndex;
      }

      // 再次检查索引有效性
      if (index === -1) {
        // 如果索引仍然无效，尝试查找第一个流式状态为 true 的问题
        for (let i = 0; i < this.currentChat.question_list.length; i++) {
          if (this.streamingStates[i] === true) {
            index = i;
            // console.log('[ChatManager] 通过遍历找到活动流索引:', index);
            break;
          }
        }
      }

      // 如果索引仍为 -1，但有问题列表，则尝试使用最后一个问题
      if (index === -1 && this.currentChat.question_list && this.currentChat.question_list.length > 0) {
        index = this.currentChat.question_list.length - 1;
      }

      // 检查该索引是否已经在停止过程中
      if (this.stoppingIndexes[index]) {
        return;
      }

      // 立即重置提交状态，避免用户界面卡住
      this.isSubmitting = false;

      // 立即清除所有流式状态
      Object.keys(this.streamingStates).forEach(idx => {
        this.$store.commit('chat/setStreaming', {
          index: parseInt(idx),
          isStreaming: false
        });
      });

      if (index !== -1) {
        this.$set(this.stoppingIndexes, index, true);
        this.$store.dispatch('chat/stopGenerating', index)
            .then((result) => {
              if (result.localOnly) {
                this.$message.warning(result.message || '已在本地停止，但无法确认服务器状态');
              }
            })
            .catch((error) => {
              console.error('[ChatManager] 停止失败:', error);
            })
            .finally(() => {
              this.$delete(this.stoppingIndexes, index);
            });
      } else {
        this.$message.warning('无法停止生成，未找到正在生成的内容');
      }
    }
  },
  async mounted() {
    try {
      await this.$store.dispatch('settings/fetchModels');
    } catch (error) {
      this.$message.error('获取模型列表失败，请检查后端并刷新页面');
    }
  }
}
</script>

<style lang="scss" scoped>
.chat-manager {
  flex: 1;
  display: flex;
  flex-direction: column;
  height: 100vh;
  overflow: hidden;

  .main-content-inner {
    // flex: 1;
    display: flex;
    flex-direction: column;
    background: var(--bg-primary);
    overflow: hidden;
  }

  .chat-footer {
    position: absolute;
    bottom: 5px;
    left: 53%;
    text-align: center;
    background-color: var(--bg-primary);
    color: var(--text-secondary, #666);
    font-size: 14px;
  }
}

</style>

