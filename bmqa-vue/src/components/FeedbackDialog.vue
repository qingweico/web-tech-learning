<template>
  <el-dialog
      title="反馈问题"
      :visible="localVisible"
      @update:visible="$emit('update:visible', $event)"
      width="480px"
      custom-class="feedback-dialog">
    <el-form :model="form" class="feedback-form" ref="form">
      <el-form-item>
        <div class="feedback-title">请选择具体原因（可多选）：</div>
        <el-checkbox-group v-model="form.reasons" class="feedback-options">
          <el-checkbox label="未正确理解问题">
            <span class="checkbox-label">
              <i class="el-icon-warning-outline"></i>
              未正确理解问题
            </span>
          </el-checkbox>
          <el-checkbox label="回答内容过时">
            <span class="checkbox-label">
              <i class="el-icon-time"></i>
              回答内容过时
            </span>
          </el-checkbox>
          <el-checkbox label="内容表述冗余">
            <span class="checkbox-label">
              <i class="el-icon-document"></i>
              内容表述冗余
            </span>
          </el-checkbox>
          <el-checkbox label="缺少关键信息">
            <span class="checkbox-label">
              <i class="el-icon-info"></i>
              缺少关键信息
            </span>
          </el-checkbox>
          <el-checkbox label="有害、政治敏感">
            <span class="checkbox-label">
              <i class="el-icon-warning"></i>
              有害、政治敏感
            </span>
          </el-checkbox>
          <el-checkbox label="回答缺乏逻辑">
            <span class="checkbox-label">
              <i class="el-icon-refresh"></i>
              回答缺乏逻辑
            </span>
          </el-checkbox>
        </el-checkbox-group>
      </el-form-item>

      <el-form-item>
        <div class="feedback-title">其他意见（选填，100字以内）：</div>
        <el-input
            type="textarea"
            v-model="form.customFeedback"
            :maxlength="100"
            show-word-limit
            rows="3"
            placeholder="请输入您的其他意见..."
            resize="none"
        ></el-input>
      </el-form-item>
    </el-form>
    <span slot="footer" class="dialog-footer">
      <el-button @click="cancel" size="medium">取消</el-button>
      <el-button type="primary" @click="handleSubmit" size="medium" :disabled="!form.reasons.length">提交</el-button>
    </span>
  </el-dialog>
</template>

<script>
export default {
  name: 'FeedbackDialog',
  props: {
    visible: {
      type: Boolean,
      default: false
    },
    currentChat: {
      type: Object,
      required: true
    },
    pendingIndex: {
      type: Number,
      default: -1
    }
  },
  data() {
    return {
      form: {
        reasons: [],
        customFeedback: ''
      },
      localVisible: false
    }
  },
  watch: {
    visible(newVal) {
      this.localVisible = newVal;
      if (newVal) {
        // 当对话框显示时，重置表单
        this.form.reasons = []
        this.form.customFeedback = ''
      }
    }
  },
  methods: {
    cancel() {
      this.localVisible = false;
      this.$emit('update:visible', false);
      this.$emit('cancel');
    },
    async handleSubmit() {
      try {
        // 验证表单
        await this.$refs.form.validate();

        // 获取当前问题
        const currentQuestion = this.currentChat.question_list[this.pendingIndex];

        // 发送反馈
        await this.$store.dispatch('chat/saveFeedback', {
          dialog_id: this.currentChat.dialog_id,
          qa_index: currentQuestion ? currentQuestion.qa_index : this.pendingIndex,
          type: 'dislike',
          currentDisliked: currentQuestion.disliked,  // 传递当前点踩状态
          reasons: this.form.reasons,
          customFeedback: this.form.customFeedback.trim()
        });

        // 更新本地状态
        this.$set(currentQuestion, 'disliked', !currentQuestion.disliked);
        // 如果点踩，则取消点赞
        if (currentQuestion.disliked) {
          this.$set(currentQuestion, 'liked', false);
        }

        // 关闭对话框
        this.localVisible = false;
        this.$emit('update:visible', false);
        // 重置表单
        this.$refs.form.resetFields();

        this.$message.success('感谢您的反馈！');
      } catch (error) {
        if (error === 'cancel') {
          return;
        }
        this.$message.error('保存反馈失败');
      }
    }
  }
}
</script>

<style lang="scss" scoped>
.feedback-dialog {
  :deep(.el-dialog__header) {
    padding: 20px;
    border-bottom: 1px solid #ebeef5;
    margin: 0;

    .el-dialog__title {
      font-size: 18px;
      font-weight: 500;
      color: #303133;
    }
  }

  :deep(.el-dialog__body) {
    padding: 24px;
  }

  .feedback-form {
    .feedback-title {
      font-size: 15px;
      color: #606266;
      margin-bottom: 16px;
    }

    .feedback-options {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 16px;
      margin-bottom: 20px;

      .el-checkbox {
        margin-right: 0;
        margin-left: 0;
        height: auto;

        .checkbox-label {
          display: flex;
          align-items: center;
          gap: 8px;
          color: #606266;

          i {
            font-size: 16px;
            color: #909399;
          }
        }

        &.is-checked {
          .checkbox-label {
            color: #409EFF;

            i {
              color: #409EFF;
            }
          }
        }
      }
    }

    :deep(.el-textarea) {
      .el-textarea__inner {
        font-size: 14px;
        line-height: 1.5;
        padding: 8px 12px;

        &:focus {
          border-color: #409EFF;
        }
      }

      .el-input__count {
        background: transparent;
        color: #909399;
      }
    }
  }

  :deep(.dialog-footer) {
    padding: 16px 20px;
    border-top: 1px solid #ebeef5;
    display: flex;
    justify-content: flex-end;
    gap: 12px;

    .el-button {
      padding: 9px 20px;
      font-size: 14px;
      border-radius: 4px;

      &--primary {
        background-color: #409EFF;
        border-color: #409EFF;

        &:hover {
          background-color: #66b1ff;
          border-color: #66b1ff;
        }

        &:disabled {
          background-color: #a0cfff;
          border-color: #a0cfff;
        }
      }
    }
  }
}
</style>

