<template>
  <div>
    <h1>Vue Custom Directive Example</h1>
    <input type="text" v-focus placeholder="This input should be focused on mount">
    <p>See the input box above? It used the v-focus directive to automatically get focus when the component loaded.</p>
  </div>
</template>

<script>
export default {
  name: 'FocusExample',
  directives: {
    // The 'focus' directive is defined here locally for this component.
    focus: {
      // The mounted function runs when the element is inserted into the DOM.
      mounted(el) {
        // Focus the element.
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
}
input {
  padding: 8px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>
