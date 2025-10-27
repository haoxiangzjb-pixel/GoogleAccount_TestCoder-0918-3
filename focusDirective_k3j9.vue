<template>
  <div>
    <h1>Vue Focus Directive Example</h1>
    <input 
      type="text" 
      v-focus 
      placeholder="This input will be automatically focused when the component loads"
    />
    <br><br>
    <input 
      type="text" 
      placeholder="This input won't be focused automatically"
    />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // Register the focus directive
    focus: {
      // When the element is inserted into the DOM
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
  padding: 10px;
  font-size: 16px;
  margin: 5px;
  border: 2px solid #ccc;
  border-radius: 4px;
}
input:focus {
  border-color: #4CAF50;
  outline: none;
}
</style>