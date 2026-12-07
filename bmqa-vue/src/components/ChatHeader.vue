<template>
  <header class="main-header">
  </header>
</template>

<script>
export default {
  name: 'ChatHeader',
  props: {
    currentModel: {
      type: String,
      required: true
    }
  },
  watch: {
    currentModel(newVal, oldVal) {
      console.log('ChatHeader - 模型已更新:', oldVal, '->', newVal);
    }
  },
  mounted() {
    console.log('ChatHeader - 初始模型:', this.currentModel);
  }
}
</script>

<style lang="scss" scoped>
.main-header {
  padding-left: 20px;
  border-bottom: 1px solid var(--border-color);

  h1 {
    margin: 0;
    font-size: 24px;
    color: var(--text-primary);
  }

  .model-info {
    margin-top: 8px;

    .current-model {
      font-size: 14px;
      font-weight: 500;
      color: var(--text-primary);
      margin-bottom: 4px;
    }

    .model-description {
      font-size: 13px;
      color: var(--text-secondary);
      line-height: 1.5;
    }
  }
}
</style>

