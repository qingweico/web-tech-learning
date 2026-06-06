<script setup>
import {ref} from 'vue'
import ConfirmClearInput from './ConfirmClearInput.vue'

const text = ref('这是一段文本')
</script>

<template>

  <div class="card">
    <h4 class="title">确认清空输入框</h4>

    <ConfirmClearInput
        v-model="text"
        placeholder="请输入内容"
        show-word-limit
        maxlength="20"
        type="text"
    >
      <template #default="{ onClear, ...attrs }">
        <el-input
            v-bind="attrs"
            clearable
            @clear="onClear"
        />
      </template>
    </ConfirmClearInput>

    <p class="preview-text">当前父组件 text 的值: <code>"{{ text }}"</code></p>
  </div>
</template>

<style scoped>

.card {
  background: #ffffff;
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.05);
  width: 400px;
}

.title {
  margin-top: 0;
  margin-bottom: 20px;
  color: #303133;
}

.preview-text {
  margin-top: 20px;
  font-size: 14px;
  color: #606266;
}

.preview-text code {
  background-color: #f0f2f5;
  padding: 2px 6px;
  border-radius: 4px;
  color: #409eff;
  font-family: monospace;
}
</style>
