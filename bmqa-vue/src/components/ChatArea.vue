<template>
  <div class="chat-container" ref="chatContainer">
    <div v-if="questionList.length === 0" class="empty-state">
      <div class="empty-message">
        <img src="../assets/styles/logo.png" alt="大模型问答助手" class="welcome-logo">
        <h2>我是大模型问答助手</h2>
        <p>可以帮你分析文件、写文章，无需担心安全问题，请把你的任务交给我吧~</p>
      </div>
    </div>
    <template v-if="questionList.length > 0">
      <div v-for="(qa, index) in qaWithStreamingStatus"
           :key="index"
           class="qa-block">
        <div class="question">
          <div class="content">
            <!-- 显示附件信息 -->
            <div v-if="qa.attachments && qa.attachments.length" class="attachments">
              <div v-for="(attachment, idx) in qa.attachments" :key="idx" class="attachment-item">
                <i class="el-icon-document"></i>
                <span class="file-name">{{ formatFileName(attachment.fileName) }}</span>
              </div>
              <div class="divider"></div>
            </div>
            <span class="text">{{ qa.question }}</span>
          </div>
        </div>
        <!-- 问题复制按钮 -->
        <div class="question-actions">
          <el-tooltip content="复制问题" placement="top">
            <el-button
                class="op-btn"
                size="small"
                @click="copyQuestion(qa.question)"
                :title="copiedQuestion === qa.question ? '已复制' : '复制问题'">
              <i :class="copiedQuestion === qa.question ? 'el-icon-check' : 'el-icon-document-copy'"></i>
            </el-button>
          </el-tooltip>
        </div>
        <div class="answer">
          <div class="avatar answer-avatar">
            <img src="../assets/styles/logo.png" alt="AI" class="avatar-logo">
          </div>
          <div class="content">

            <!-- 思考内容显示 -->
            <div v-if="qa.thinkingContent" class="reasoning-container">
              <div class="reasoning-header">
                <el-button
                    class="reasoning-toggle-btn"
                    type="text"
                    size="mini"
                    @click="toggleReasoning(index)">
                  <i :class="getReasoningCollapsed(index) ? 'el-icon-arrow-right' : 'el-icon-arrow-down'"></i>
                  思考过程
                </el-button>
              </div>
              <div
                  v-show="!getReasoningCollapsed(index)"
                  class="reasoning-content markdown-content">
                <div v-html="qa.thinkingHtml" class="reasoning-text"></div>
              </div>
            </div>

            <div class="main-answer markdown-content" :class="{'error-state': isErrorMessage(qa.rawMarkdown)}">
              <div v-html="qa.renderedHtml" class="answer-content"></div>
            </div>
            <!--答案来源部分-->
            <div class="actions">
              <span v-if="!qa.isStreaming" class="model-info">答案来源：{{ qa.modelType }}</span>
              <!-- 修改复制按钮，添加tooltip -->
              <el-tooltip content="复制" placement="top">
                <el-button
                    class="op-btn"
                    size="small"
                    :disabled="!qa.rawMarkdown || isErrorMessage(qa.rawMarkdown)"
                    @click="copyAnswer(qa.rawMarkdown)"
                    :title="copied === qa.rawMarkdown ? '已复制' : '复制'">
                  <i :class="copied === qa.rawMarkdown ? 'el-icon-check' : 'el-icon-document-copy'"></i>
                </el-button>
              </el-tooltip>

              <!-- 修改下载按钮，添加tooltip -->
              <el-tooltip content="下载" placement="top">
                <el-dropdown
                    @command="handleDownload($event, qa.renderedHtml, qa.question)"
                    :disabled="!qa.renderedHtml || isErrorMessage(qa.renderedHtml)">
                  <el-button
                      class="op-btn"
                      size="small"
                      :disabled="!qa.rawMarkdown || isErrorMessage(qa.rawMarkdown)"
                      title="下载">
                    <i class="el-icon-download"></i>
                  </el-button>
                  <el-dropdown-menu slot="dropdown">
                    <el-dropdown-item command="word">下载为Word</el-dropdown-item>
                    <el-dropdown-item command="pdf">下载为PDF</el-dropdown-item>
                  </el-dropdown-menu>
                </el-dropdown>
              </el-tooltip>

              <!-- 修改点赞按钮，添加tooltip -->
              <el-tooltip content="点赞" placement="top">
                <el-button
                    class="op-btn like-btn"
                    size="small"
                    :disabled="qa.isStreaming || isErrorMessage(qa.rawMarkdown)"
                    :class="{ 'active': qa.liked }"
                    @click="handleLike(index)"
                    title="点赞">
                  <img
                      :src="qa.liked ? require('@/assets/like_after.png') : require('@/assets/like.png')"
                      alt="点赞"
                      class="feedback-icon"
                  />
                </el-button>
              </el-tooltip>

              <!-- 修改点踩按钮，添加tooltip -->
              <el-tooltip content="点踩" placement="top">
                <el-button
                    class="op-btn dislike-btn"
                    size="small"
                    :disabled="qa.isStreaming || isErrorMessage(qa.rawMarkdown)"
                    :class="{ 'active': qa.disliked }"
                    @click="handleDislike(index)"
                    title="点踩">
                  <img
                      :src="qa.disliked ? require('@/assets/dislike_after.png') : require('@/assets/dislike.png')"
                      alt="点踩"
                      class="feedback-icon"
                  />
                </el-button>
              </el-tooltip>

              <!-- 修改删除按钮，添加tooltip -->
              <el-tooltip content="删除" placement="top">
                <el-button
                    class="op-btn"
                    size="small"
                    :disabled="qa.isStreaming"
                    @click="deleteQA(index)"
                    title="删除">
                  <i class="el-icon-delete"></i>
                </el-button>
              </el-tooltip>
            </div>
          </div>
        </div>
      </div>

      <!-- 反馈对话框 -->
      <FeedbackDialog
          :visible.sync="feedbackVisible"
          :currentChat="currentChat"
          :pendingIndex="pendingDeleteIndex"
          @cancel="cancelFeedback"
          @submit="handleSubmitFeedback"
      />
    </template>
  </div>
</template>

<script>
import FeedbackDialog from './FeedbackDialog.vue'
import { mapState } from 'vuex'
import DownloadUtils from '@/utils/downloadUtils'

export default {
  name: 'ChatArea',
  components: {
    FeedbackDialog
  },
  props: {
    questionList: {
      type: Array,
      required: true
    },
    showReasoning: {
      type: Boolean,
      default: false
    },
    currentChat: {
      type: Object,
      required: true
    }
  },
  computed: {
    ...mapState({
      streamingStates: state => state.chat.streamingStates
    }),

    // 为每个问答项目计算是否处于流式状态
    qaWithStreamingStatus() {
      // console.log('Computing qaWithStreamingStatus:', this.questionList, this.streamingStates);
      return this.questionList.map((qa, index) => {
        const isStreaming = this.streamingStates[index] || false;
        // console.log(`问答项 ${index} 流式状态:`, isStreaming, '内容:', qa.question, qa.rawMarkdown);
        return {
          ...qa,
          isStreaming
        };
      });
    }
  },
  data() {
    return {
      feedbackVisible: false,
      pendingDeleteIndex: -1,
      reasoningCollapsed: {},
      shouldAutoScroll: true,
      lastScrollHeight: 0,
      userScrolled: false,
      copied: '', // 新增：用于跟踪复制状态
      copiedQuestion: '' // 新增：用于跟踪问题复制状态
    }
  },
  watch: {
    questionList: {
      deep: true,
      handler(newList, oldList) {
        this.initReasoningCollapsed();
        // 只保留自动滚动逻辑
        this.$nextTick(() => {
          const container = this.$refs.chatContainer;
          if (!container) return;
          if (newList.length > oldList.length) {
            this.shouldAutoScroll = true;
            this.userScrolled = false;
          }
          if (this.shouldAutoScroll && !this.userScrolled) {
            container.scrollTop = container.scrollHeight;
          }
        });
      }
    }
  },
  methods: {
    // 初始化思考折叠状态数组
    initReasoningCollapsed() {
      this.questionList.forEach((qa, index) => {
        // 使用更可靠的唯一键，如问题ID或索引
        const key = qa.id || `qa-${index}`;
        // 如果对象中对应键没有值，则设置为false（展开状态）
        if (this.reasoningCollapsed[key] === undefined) {
          this.$set(this.reasoningCollapsed, key, false);
        }
      });
    },
    // 格式化文件名的方法，去掉时间戳（下划线前的内容）
    formatFileName(fileName) {
      if (!fileName) return '';
      // 如果文件名包含下划线，只显示下划线后面的部分
      const parts = fileName.split('_');
      if (parts.length > 1) {
        // 检查第一部分是否可能是时间戳（纯数字）
        if (/^\d+$/.test(parts[0])) {
          return parts.slice(1).join('_');
        }
      }
      // 如果没有下划线或第一部分不是时间戳，返回原始文件名
      return fileName;
    },
    // 检查是否是错误消息
    isErrorMessage(answer) {
      if (!answer) return false;
      return answer.includes('class="error-message"');
    },
    copyAnswer(answer) {
      if (!answer) return;

      // 创建临时元素来解析HTML内容
      const tempElement = document.createElement('div');
      tempElement.innerHTML = answer;

      // 获取纯文本内容，不含HTML标签
      const plainText = tempElement.textContent || tempElement.innerText || '';

      // 尝试使用execCommand方法复制（兼容性更好）
      try {
        const textArea = document.createElement('textarea');
        textArea.value = plainText;

        // 设置样式使其不可见
        textArea.style.position = 'fixed';
        textArea.style.left = '0';
        textArea.style.top = '0';
        textArea.style.width = '2em';
        textArea.style.height = '2em';
        textArea.style.opacity = '0';
        textArea.style.padding = '0';
        textArea.style.border = 'none';
        textArea.style.outline = 'none';
        textArea.style.boxShadow = 'none';
        textArea.style.background = 'transparent';

        document.body.appendChild(textArea);
        textArea.focus();
        textArea.select();

        const successful = document.execCommand('copy');
        document.body.removeChild(textArea);

        if (successful) {
          this.$message.success('已复制到剪贴板');
          this.copied = answer; // 更新复制状态
          return;
        }
      } catch (err) {
        // console.log('execCommand复制失败，尝试使用Clipboard API:', err);
      }

      // 如果execCommand方法失败，尝试使用Clipboard API
      if (navigator && navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
        navigator.clipboard.writeText(plainText)
            .then(() => {
              this.$message.success('已复制到剪贴板');
              this.copied = answer; // 更新复制状态
            })
            .catch((error) => {
              console.error('Clipboard API复制失败:', error);

              // 最后的备选方案：提示用户手动复制
              this.showCopyAlert(plainText);
            });
      } else {
        // 如果Clipboard API不可用，提示用户手动复制
        this.showCopyAlert(plainText);
      }
    },

    // 复制问题文本
    copyQuestion(question) {
      if (!question) return;

      // 尝试使用execCommand方法复制（兼容性更好）
      try {
        const textArea = document.createElement('textarea');
        textArea.value = question;

        // 设置样式使其不可见
        textArea.style.position = 'fixed';
        textArea.style.left = '0';
        textArea.style.top = '0';
        textArea.style.width = '2em';
        textArea.style.height = '2em';
        textArea.style.opacity = '0';
        textArea.style.padding = '0';
        textArea.style.border = 'none';
        textArea.style.outline = 'none';
        textArea.style.boxShadow = 'none';
        textArea.style.background = 'transparent';

        document.body.appendChild(textArea);
        textArea.focus();
        textArea.select();

        const successful = document.execCommand('copy');
        document.body.removeChild(textArea);

        if (successful) {
          this.$message.success('问题已复制到剪贴板');
          this.copiedQuestion = question; // 更新复制状态
          // 3秒后重置复制状态
          setTimeout(() => {
            this.copiedQuestion = '';
          }, 3000);
          return;
        }
      } catch (err) {
        // console.log('execCommand复制失败，尝试使用Clipboard API:', err);
      }

      // 如果execCommand方法失败，尝试使用Clipboard API
      if (navigator && navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
        navigator.clipboard.writeText(question)
            .then(() => {
              this.$message.success('问题已复制到剪贴板');
              this.copiedQuestion = question; // 更新复制状态
              // 3秒后重置复制状态
              setTimeout(() => {
                this.copiedQuestion = '';
              }, 3000);
            })
            .catch((error) => {
              console.error('Clipboard API复制失败:', error);

              // 最后的备选方案：提示用户手动复制
              this.showCopyAlert(question);
            });
      } else {
        // 如果Clipboard API不可用，提示用户手动复制
        this.showCopyAlert(question);
      }
    },

    // 显示手动复制提示
    showCopyAlert(text) {
      // 创建一个弹出框，显示要复制的文本
      this.$alert(text, '请手动复制下面的文本', {
        confirmButtonText: '确定',
        callback: () => {
          this.$message({
            type: 'info',
            message: '您可以使用Ctrl+C (或Cmd+C) 复制文本'
          });
        }
      });
    },

    deleteQA(index) {
      // 先询问用户确认
      this.$confirm('确定要删除这条对话吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning'
      }).then(async () => {
        try {
          const currentQuestion = this.currentChat.question_list[index];
          console.log("currentQuestion=",currentQuestion)
          await this.$store.dispatch('chat/deleteQA', {
            dialogId: this.currentChat.dialog_id,
            qaIndex: currentQuestion.qa_index  // 使用后端返回的qa_index
          });
          this.$message.success('删除成功');
        } catch (error) {
          this.$message.error('删除失败');
        }
      }).catch(() => {
        // 用户取消操作，不做任何处理
      });
    },

    scrollToBottom() {
      if (!this.shouldAutoScroll) return;

      try {
        const container = this.$refs.chatContainer;
        if (container) {
          container.scrollTop = container.scrollHeight;
        }
      } catch (error) {
        console.error('滚动到底部失败:', error);
      }
    },

    // 处理点踩按钮点击
    handleDislike(index) {
      if (this.isErrorMessage(this.currentChat.question_list[index].rawMarkdown)) {
        this.$message.warning('无法对错误消息进行反馈');
        return;
      }

      const currentQuestion = this.currentChat.question_list[index];

      // 检查当前是否已经是点踩状态
      if (currentQuestion.disliked) {
        // 如果已经是点踩状态，则直接取消点踩
        this.cancelDislike(index);
      } else {
        // 如果不是点踩状态，则显示反馈对话框
        this.pendingDeleteIndex = index;
        this.feedbackVisible = true;
      }
    },

    // 取消点踩的方法
    async cancelDislike(index) {
      try {
        const currentQuestion = this.currentChat.question_list[index];
        await this.$store.dispatch('chat/saveFeedback', {
          dialog_id: this.currentChat.dialog_id,
          qa_index: currentQuestion.qa_index,
          type: 'dislike',
          currentDisliked: true, // 当前是已点踩状态，要取消
          reasons: [], // 清空理由
          customFeedback: '' // 清空自定义反馈
        });

        // 更新本地状态
        this.$set(currentQuestion, 'disliked', false);
        this.$message.success('已取消点踩');
      } catch (error) {
        this.$message.error('操作失败，请重试');
      }
    },

    // 处理点赞按钮点击
    async handleLike(index) {
      try {
        const currentQuestion = this.currentChat.question_list[index];
        await this.$store.dispatch('chat/saveFeedback', {
          dialog_id: this.currentChat.dialog_id,
          qa_index: currentQuestion.qa_index,
          type: 'like',
          currentLiked: currentQuestion.liked  // 传递当前点赞状态
        });

        // 更新本地状态
        this.$set(currentQuestion, 'liked', !currentQuestion.liked);
        // 如果点赞，则取消点踩
        if (currentQuestion.liked) {
          this.$set(currentQuestion, 'disliked', false);
        }

        // 根据点赞状态显示不同的提示
        if (currentQuestion.liked) {
          this.$message.success('已收到您的反馈！');
        } else {
          this.$message.success('已取消点赞！');
        }
      } catch (error) {
        this.$message.error('保存反馈失败');
      }
    },

    // 取消反馈
    cancelFeedback() {
      this.feedbackVisible = false;
      this.pendingDeleteIndex = -1;
    },

    // 处理提交反馈
    async handleSubmitFeedback(feedbackData) {
      try {
        // 将反馈数据传递给父组件处理
        await this.$emit('submit-feedback', feedbackData);
      } catch (error) {
        console.error('提交反馈失败:', error);
      } finally {
        this.feedbackVisible = false;
        this.pendingDeleteIndex = -1;
      }
    },

    // 切换思考内容的展开/折叠状态
    toggleReasoning(index) {
      const qa = this.questionList[index];
      const key = qa.id || `qa-${index}`;

      // 防止事件冒泡
      event && event.stopPropagation();

      // 使用Vue的$set确保响应式更新
      this.$set(this.reasoningCollapsed, key, !this.reasoningCollapsed[key]);

      // 强制下一帧更新DOM
      this.$nextTick(() => {
        // 记录按钮位置，如果需要的话可以滚动到这个位置
        const btn = document.querySelector(`.qa-block:nth-child(${index + 1}) .reasoning-toggle-btn`);
        if (btn) {
          // console.log(`Button position: ${btn.getBoundingClientRect().top}`);
        }
      });

      // console.log(`Toggle reasoning for ${key}:`, this.reasoningCollapsed[key]);
    },

    // 获取指定问答的折叠状态
    getReasoningCollapsed(index) {
      const qa = this.questionList[index];
      const key = qa.id || `qa-${index}`;
      return this.reasoningCollapsed[key] || false;
    },

    handleScroll(event) {
      const container = event.target;
      const { scrollTop, scrollHeight, clientHeight } = container;

      // 如果用户向上滚动，标记为手动滚动
      if (scrollHeight - (scrollTop + clientHeight) > 100) {
        this.userScrolled = true;
        this.shouldAutoScroll = false;
      }

      // 如果用户滚动到底部，重置自动滚动
      if (scrollHeight - (scrollTop + clientHeight) < 10) {
        this.userScrolled = false;
        this.shouldAutoScroll = true;
      }
    },

    // 加载MathJax
    loadMathJax() {
      // 检查是否已经加载了MathJax
      if (window.MathJax) {
        return;
      }

      // 创建script元素加载MathJax
      const script = document.createElement('script');
      // script.src = 'https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js';
      script.async = true;

      // 配置MathJax
      window.MathJax = {
        tex: {
          inlineMath: [['$', '$'], ['\\(', '\\)']],
          displayMath: [['$$', '$$'], ['\\[', '\\]']],
          processEscapes: true,
          processEnvironments: true,
          packages: ['base', 'ams', 'noerrors', 'noundefined']
        },
        options: {
          skipHtmlTags: ['script', 'noscript', 'style', 'textarea', 'pre'],
          ignoreHtmlClass: 'tex2jax_ignore',
          processHtmlClass: 'tex2jax_process'
        },
        startup: {
          pageReady: () => {
            return window.MathJax.startup.defaultPageReady().then(() => {
              // console.log('MathJax initial typesetting complete');
            });
          }
        }
      };

      document.head.appendChild(script);
    },

    async submitQuestion() {
      if (!this.question.trim() && this.attachments.length === 0) return;

      try {
        const result = await this.$store.dispatch('chat/submitQuestion', {
          question: this.question,
          attachments: this.attachments,
          showReasoning: this.showReasoning,
          modelType: this.selectedModel
        });

        if (!result.success) {
          // 显示错误消息
          if (result.errorType === 'length') {
            // 清空输入
            this.question = '';
            this.attachments = [];
            return;
          } else if (result.errorType === 'model') {
            // 模型错误显示弹框提示
          }
        }

        // 清空输入
        this.question = '';
        this.attachments = [];
      } catch (error) {
        console.error('提交问题失败:', error);
      }
    },

    // 处理下载的方法
    handleDownload(type, answer, question) {
      if (!answer || this.isErrorMessage(answer)) return;

      // 使用下载工具类处理下载
      DownloadUtils.handleDownload(type, answer, question, {
        success: (message) => {
          // 关闭之前的加载提示（通过显示成功消息来替换）
          this.$message.success(message);
        },
        error: (message) => {
          // 关闭之前的加载提示（通过显示错误消息来替换）
          this.$message.error(message);
        },
        info: (message, options) => this.$message({ message, type: 'info', ...options })
      });
    },
  },
  updated() {
    this.$nextTick(() => {
      this.scrollToBottom()
    })
  },
  mounted() {
    // 初始化思考折叠状态数组，默认全部展开
    this.initReasoningCollapsed();

    // 添加滚动事件监听
    const container = this.$refs.chatContainer;
    if (container) {
      container.addEventListener('scroll', this.handleScroll);
    }

    // 加载MathJax
    this.loadMathJax();

    // 添加复制代码的全局函数
    window.copyCode = (codeId) => {
      const codeElement = document.getElementById(codeId);
      if (!codeElement) return;

      const text = codeElement.textContent || codeElement.innerText || '';

      // 尝试使用execCommand方法（兼容性更好）
      try {
        const textArea = document.createElement('textarea');
        textArea.value = text;

        // 设置样式使其不可见
        textArea.style.position = 'fixed';
        textArea.style.left = '0';
        textArea.style.top = '0';
        textArea.style.width = '2em';
        textArea.style.height = '2em';
        textArea.style.opacity = '0';
        textArea.style.padding = '0';
        textArea.style.border = 'none';
        textArea.style.outline = 'none';
        textArea.style.boxShadow = 'none';
        textArea.style.background = 'transparent';

        document.body.appendChild(textArea);
        textArea.focus();
        textArea.select();

        const successful = document.execCommand('copy');
        document.body.removeChild(textArea);

        if (successful) {
          this.$message.success('代码已复制到剪贴板');
          return;
        }
      } catch (err) {
        // console.log('execCommand复制代码失败:', err);
      }

      // 如果execCommand失败，尝试Clipboard API
      if (navigator && navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
        navigator.clipboard.writeText(text)
            .then(() => {
              this.$message.success('代码已复制到剪贴板');
            })
            .catch((err) => {
              console.error('复制失败:', err);

              // 显示弹窗让用户手动复制
              this.$alert(text, '请手动复制下面的代码', {
                confirmButtonText: '确定',
                callback: () => {
                  this.$message({
                    type: 'info',
                    message: '您可以使用Ctrl+C (或Cmd+C) 复制代码'
                  });
                }
              });
            });
      } else {
        // 如果Clipboard API不可用，提示用户手动复制

        // 显示弹窗让用户手动复制
        this.$alert(text, '请手动复制下面的代码', {
          confirmButtonText: '确定',
          callback: () => {
            this.$message({
              type: 'info',
              message: '您可以使用Ctrl+C (或Cmd+C) 复制代码'
            });
          }
        });
      }
    };
  },
  beforeDestroy() {
    // 移除滚动事件监听
    const container = this.$refs.chatContainer;
    if (container) {
      container.removeEventListener('scroll', this.handleScroll);
    }

    // 移除全局函数
    delete window.copyCode;
  }
}
</script>

<style lang="scss" scoped>
.chat-container {
  flex: 1;
  overflow-y: auto;
  margin-top: 10px;
  height: 100%;
  max-height: calc(100vh - 180px); /* 减去头部和输入框的高度 */
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  font-size: 18px;
  font-family: "Microsoft YaHei", "微软雅黑", sans-serif; /* 设置全局微软雅黑字体 */
  letter-spacing: 0.8px; /* 增加字符间距 */

  /* 让一问一答内容居中且不铺满页面 */
  .qa-block {
    width: 70%;
    margin: 0 auto;
  }

  /* 新对话和首页欢迎状态 */
  .empty-state {
    margin-top: 5%;
    flex: 1;
    display: flex;
    justify-content: center;
    align-items: center;

    .empty-message {
      text-align: center;
      color: var(--text-secondary);
      max-width: 800px;
      padding: 2rem;

      .welcome-logo {
        width: 120px;
        height: 120px;
        margin-bottom: 20px;
      }

      h2 {
        font-size: 24px;
        color: var(--text-primary);
        margin-bottom: 16px;
        font-weight: 500;
      }

      p {
        font-size: 16px;
        line-height: 1.6;
        color: var(--text-secondary);
      }
    }
  }

  .qa-block {
    margin-bottom: 30px;
    &:last-child {
      margin-bottom: 0;
    }

    .question {
      margin-bottom: 15px;
      display: flex;
      justify-content: flex-end;
      align-items: flex-start;
      gap: 12px;

      .content {
        margin-right: 40px;
        background: #e4eef8;
        padding: 12px 16px;
        border-radius: 8px 8px 8px 8px;
        max-width: 80%;
        position: relative;
        font-size: 15px; //提问字体大小
        /*提问里的文本*/
        .text {
          word-break: break-word;
          line-height: 1.5;
          white-space: pre-wrap; /* 保留换行和空格，同时允许自动换行 */
          font-family: "Microsoft YaHei", "微软雅黑", sans-serif; /* 问题字体 */
          letter-spacing: 1px; /* 增加问题字符间距 */
        }

        .attachments {
          margin-bottom: 8px;

          .attachment-item {
            display: flex;
            align-items: center;
            padding: 4px 8px;
            margin-bottom: 4px;
            background-color: rgba(255, 255, 255, 0.3);
            border-radius: 4px;

            i {
              margin-right: 8px;
              color: #333;
            }

            .file-name {
              font-size: 13px;
              color: #333;
              word-break: break-all;
            }
          }

          .divider {
            height: 1px;
            background-color: rgba(0, 0, 0, 0.1);
            margin: 8px 0;
          }
        }
      }
      /*回答时蓝壮壮头像*/
      .avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: #ffffff;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        overflow: hidden; /* 确保图片不会溢出圆形边界 */

        i {
          color: #fff;
          font-size: 16px;
        }

        .user-avatar {
          width: 80%;
          height: 80%;
          object-fit: cover;
          border-radius: 50%;
        }
      }
    }

    // 回答底部几个按钮区域样式
    .question-actions {
      display: flex;
      justify-content: flex-end;
      margin-bottom: 15px;
      margin-right: 40px;

    }

    .answer {
      display: flex;
      gap: 12px;
      align-items: flex-start;

      .avatar {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: #909399;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
        overflow: hidden; /* 确保图片不会溢出圆形边界 */

        i {
          color: #fff;
          font-size: 16px;
        }

        &.answer-avatar {
          background-color: #f5f5f7; /* 更浅的背景色，让logo更突出 */

          .avatar-logo {
            width: 80%;
            height: 80%;
            object-fit: contain;
          }
        }
      }

      .content {
        background: var(--bg-primary);
        padding: 16px;
        border-radius: 0 8px 8px 8px;
        margin-bottom: 10px;
        flex: 1;
        max-width: 80%;

        .reasoning {
          color: var(--text-secondary);
          font-size: 13px;
          line-height: 1.5;
          margin-bottom: 12px;
          background-color: rgba(0, 0, 0, 0.02);
          border-radius: 6px;
          padding: 10px 12px;
          border-bottom: 1px dashed var(--border-color);
        }

        /* 思考控制按钮区域 */
        .reasoning-header {
          display: flex;
          align-items: center;
          margin-bottom: 8px;
          min-height: 22px; /* 固定高度确保按钮位置稳定 */
        }

        /* 按钮样式 */
        .reasoning-toggle-btn {
          padding: 0;
          font-size: 13px;
          font-weight: normal;
          color: var(--text-secondary);

          &:hover {
            color: var(--active-color);
          }
        }

        /* 思考内容样式 */
        .reasoning-content {
          overflow: hidden;
          padding: 8px 12px;
        }

        /* 展开/折叠动画 */
        .expand-enter-active,
        .expand-leave-active {
          transition: all 0.3s ease;
          max-height: 1000px; /* 足够大的最大高度 */
          overflow: hidden;
        }

        .expand-enter,
        .expand-leave-to {
          max-height: 0;
          opacity: 0;
          padding-top: 0;
          padding-bottom: 0;
          margin-top: 0;
          margin-bottom: 0;
        }
      }

      .main-answer {
        margin-bottom: 12px;
        word-break: break-word;
        white-space: normal;
        .answer-content {
          white-space: normal;
        }
      }
      .actions {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-top: 12px;
        padding-top: 8px;
        .model-info {
          font-size: 12px;
          color: var(--text-secondary);
          margin-right: auto;
          padding: 2px 8px;
          background-color: var(--bg-secondary);
          border-radius: 4px;
        }

        .el-button {
          padding: 6px 12px;

          &.is-disabled {
            opacity: 0.6;
          }
        }
      }
    }
  }
}

.typing-cursor {
  display: inline-block;
  width: 2px;
  height: 1em;
  background-color: currentColor;
  margin-left: 2px;
  animation: blink 1s step-end infinite;
}

@keyframes blink {
  from, to {
    opacity: 1;
  }
  50% {
    opacity: 0;
  }
}

.message-actions {
  .stop-btn {
    color: #F56C6C;

    &:hover {
      color: #F78989;
    }
  }
}


/* 操作按钮样式 */
.actions {
  display: flex;
  align-items: center;
  margin-top: 10px;
  justify-content: flex-end;

  .op-btn {
    margin-left: 8px;
    transition: all 0.3s ease;
    border: none;
    background: white;
    padding: 6px 12px;

    /* 鼠标悬停时显示阴影 */
    &:hover, &:focus {
      background: #e6e3e3 !important;
      border-color: #EAEAEA !important;
      color: #333 !important;
      box-shadow: 0 2px 12px rgba(0,0,0,0.1);
      transform: translateY(-2px);
    }

    /* 激活状态 */
    &.active {
      background-color: #F5F7FA;
    }

    /* 图标调整 */
    i {
      font-size: 16px;
    }

    /* 点赞/点踩图标 */
    .feedback-icon {
      width: 16px;
      height: 16px;
      vertical-align: middle;
    }
  }

  /* 点赞和点踩按钮样式 */
  .like-btn, .dislike-btn {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 6px 10px;
  }

  /* 模型信息左对齐，按钮右对齐 */
  .model-info {
    margin-right: auto;
    font-size: 12px;
    color: #909399;
  }
}
</style>

