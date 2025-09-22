<template>
  <div class="demo-container">
    <h1>Vue 自定义指令演示</h1>
    <p>下面的输入框在页面加载时会自动聚焦：</p>
    <input v-focus class="input-field" placeholder="我是被聚焦的输入框" />
    
    <p>下面的输入框是普通的，不会自动聚焦：</p>
    <input class="input-field" placeholder="我是普通的输入框" />
  </div>
</template>

<script>
export default {
  name: 'DemoComponent'
}
</script>

<style scoped>
.demo-container {
  max-width: 500px;
  margin: 50px auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  font-family: Arial, sans-serif;
}

.input-field {
  width: 100%;
  padding: 12px;
  margin-top: 10px;
  box-sizing: border-box;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>