<template>
  <div class="sidebar-resizer"
       @mousedown="startResize"
       title="调整宽度">
  </div>
</template>

<script>
export default {
  name: 'SidebarResizer',
  data() {
    return {
      isResizing: false,
      minWidth: 180,
      maxWidth: 500
    }
  },
  methods: {
    startResize(e) {
      this.isResizing = true;
      document.addEventListener('mousemove', this.resize);
      document.addEventListener('mouseup', this.stopResize);
      e.preventDefault();

      // 通知父组件开始调整大小
      this.$emit('resize-start');
    },

    resize(e) {
      if (!this.isResizing) return;

      const newWidth = e.clientX;
      // 限制最小宽度和最大宽度
      if (newWidth >= this.minWidth && newWidth <= this.maxWidth) {
        // 通知父组件更新宽度
        this.$emit('resize-update', newWidth);
      }
    },

    stopResize() {
      if (!this.isResizing) return;

      this.isResizing = false;
      document.removeEventListener('mousemove', this.resize);
      document.removeEventListener('mouseup', this.stopResize);

      // 通知父组件结束调整大小
      this.$emit('resize-end');
    }
  },
  // 确保在组件销毁时移除事件监听
  beforeDestroy() {
    document.removeEventListener('mousemove', this.resize);
    document.removeEventListener('mouseup', this.stopResize);
  }
}
</script>

<style lang="scss" scoped>
.sidebar-resizer {
  width: 5px;
  height: 100%;
  background-color: var(--border-color);
  cursor: col-resize;
  position: relative;
  z-index: 10;

  &:hover, &:active {
    background-color: var(--active-border);
  }
}
</style>

