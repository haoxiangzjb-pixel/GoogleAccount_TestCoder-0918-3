<template>
  <div>
    <input v-focus placeholder="This input is focused on page load" />
    <input placeholder="This input is not focused" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo'
}
</script>

<style scoped>
input {
  display: block;
  margin: 10px 0;
  padding: 8px;
}
</style>