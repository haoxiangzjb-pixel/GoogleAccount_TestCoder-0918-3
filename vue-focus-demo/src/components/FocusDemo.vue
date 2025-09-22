<template>
  <div class="container">
    <h1>Vue 自定义聚焦指令演示</h1>
    <label for="focused-input">这个输入框会自动聚焦:</label>
    <input id="focused-input" v-focus class="input-field" type="text" placeholder="我是自动聚焦的" />

    <label for="normal-input">这个输入框是普通的:</label>
    <input id="normal-input" class="input-field" type="text" placeholder="我是普通的" />
  </div>
</template>

<script>
export default {
  name: 'FocusDemo'
}
</script>

<style scoped>
.container {
  max-width: 500px;
  margin: 2rem auto;
  padding: 1rem;
  border: 1px solid #e0e0e0;
  border-radius: 8px;
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.input-field {
  width: 100%;
  padding: 0.8rem;
  margin: 0.5rem 0 1.5rem 0;
  box-sizing: border-box;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 1rem;
}

label {
  display: block;
  margin-bottom: 0.3rem;
  font-weight: bold;
}
</style>