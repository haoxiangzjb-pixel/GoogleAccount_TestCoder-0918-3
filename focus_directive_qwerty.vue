<template>
  <div>
    <input type="text" v-focus placeholder="This input should be focused on mount" />
    <p>Custom directive 'v-focus' is applied to the input above.</p>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Define the custom 'focus' directive
    focus: {
      // Called after the element is inserted into the DOM
      mounted(el) {
        // Focus the element
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>