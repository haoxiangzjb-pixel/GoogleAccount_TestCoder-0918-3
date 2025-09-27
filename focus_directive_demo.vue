<template>
  <div>
    <h1>Vue 自定义指令示例</h1>
    <input type="text" v-focus placeholder="这个输入框应该在页面加载时自动聚焦">
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦">
  </div>
</template>

<script>
// 定义一个局部的自定义指令
const focusDirective = {
  mounted: (el) => el.focus()
}

export default {
  name: 'FocusDirectiveDemo',
  directives: {
    focus: focusDirective // 注册名为 'v-focus' 的指令
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
input {
  padding: 8px;
  margin: 5px;
}
</style>
