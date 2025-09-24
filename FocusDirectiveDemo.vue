<template>
  <div>
    <h1>Vue Custom Directive Example</h1>
    <input type="text" v-focus placeholder="This input should be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input is not focused by the directive" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    focus: {
      mounted(el) {
        el.focus();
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
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>