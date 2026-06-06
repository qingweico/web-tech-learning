<script setup>
/**透传插槽*/


// 禁止当前组件的最外层 div 自动继承属性
defineOptions({
  inheritAttrs: false
})

const emit = defineEmits(['update:modelValue'])

function handleClear() {
  const ok = window.confirm('确认清空内容吗?')
  if (ok) {
    emit('update:modelValue', '')
  }
}
</script>

<template>
  <slot
      v-bind="$attrs"
      @update:model-value="(val) => emit('update:modelValue', val)"
      :on-clear="handleClear"/>
</template>
