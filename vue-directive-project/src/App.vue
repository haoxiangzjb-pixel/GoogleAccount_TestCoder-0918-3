<template>
  <div>
    <p>这是一个自定义指令聚焦输入框的示例：</p>
    <!-- 使用 v-focus 指令 -->
    <input v-focus type="text" placeholder="这个输入框会自动聚焦" />
    <input type="text" placeholder="这个输入框不会聚焦" />
  </div>
</template>

<script>
export default {
  name: 'App'
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  margin-top: 60px;
}
</style>