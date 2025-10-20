<template>
  <div>
    <h2>Vue 自定义指令 - 聚焦输入框示例</h2>
    <input 
      v-focus 
      type="text" 
      placeholder="这个输入框会自动获得焦点" 
    />
    <br><br>
    <input 
      type="text" 
      placeholder="这个输入框不会自动获得焦点" 
    />
  </div>
</template>

<script>
// 定义自定义指令
export default {
  name: 'FocusInputDemo',
  directives: {
    // 注册名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素插入到 DOM 中时触发
      mounted(el) {
        // 聚焦元素
        el.focus();
      },
      // 更新时如果需要也可以聚焦
      updated(el) {
        // 可选：在元素更新时重新聚焦
        // el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px 0;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

input:focus {
  border-color: #007bff;
  outline: none;
}
</style>