<template>
  <div>
    <h1>Vue 自定义聚焦指令示例</h1>
    <input type="text" v-focus placeholder="页面加载后此输入框将自动获得焦点">
    <p>上面的输入框使用了 v-focus 自定义指令。</p>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义一个名为 'focus' 的局部自定义指令
    focus: {
      // 在绑定元素的父组件被挂载后调用
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
h1 {
  color: #2c3e50;
}
input {
  padding: 10px;
  font-size: 16px;
  margin: 10px;
}
</style>