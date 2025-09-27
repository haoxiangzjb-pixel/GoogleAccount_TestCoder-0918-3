<template>
  <div>
    <h1>Click Counter</h1>
    <p>Button has been clicked {{ count }} times.</p>
    <button @click="increment">Click me!</button>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const count = ref(0)

const increment = () => {
  count.value++
}
</script>

<style scoped>
div {
  padding: 20px;
  text-align: center;
  font-family: Arial, sans-serif;
}

button {
  padding: 10px 20px;
  font-size: 16px;
  cursor: pointer;
}
</style>
