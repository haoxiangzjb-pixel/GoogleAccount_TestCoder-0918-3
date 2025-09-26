<template>
  <div class="hello">
    <h2>{{ msg }}</h2>
    <p>You clicked the button {{ count }} times.</p>
    <button @click="count++">Click me!</button>
  </div>
</template>

<script>
export default {
  name: 'HelloWorld',
  props: {
    msg: String
  },
  data() {
    return {
      count: 0
    }
  }
}
</script>

<style scoped>
.hello {
  text-align: center;
  margin: 40px;
}

button {
  padding: 10px 20px;
  font-size: 16px;
}
</style>