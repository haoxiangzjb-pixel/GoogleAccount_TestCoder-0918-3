<template>
  <div>
    <h2>Vue 自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有聚焦指令" />
    <br><br>
    <input v-focus-delay="1000" type="text" placeholder="这个输入框会在1秒后获得焦点" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  }
}
</script>

<style scoped>
input {
  display: block;
  margin: 10px 0;
  padding: 8px;
  width: 300px;
}
</style>