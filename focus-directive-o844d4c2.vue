<template>
  <div class="focus-directive-demo">
    <h2>Vue 自定义聚焦指令演示</h2>
    
    <div class="input-group">
      <label>自动聚焦输入框:</label>
      <input 
        type="text" 
        v-focus
        placeholder="这个输入框会自动获得焦点"
      />
    </div>
    
    <div class="input-group">
      <label>普通输入框:</label>
      <input 
        type="text" 
        placeholder="这个输入框不会自动获得焦点"
      />
    </div>
    
    <div class="input-group">
      <label>条件聚焦输入框:</label>
      <input 
        type="text" 
        v-focus="focusCondition"
        placeholder="根据条件决定是否聚焦"
      />
      <button @click="toggleFocusCondition">切换聚焦条件</button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      focusCondition: true
    }
  },
  methods: {
    toggleFocusCondition() {
      this.focusCondition = !this.focusCondition;
    }
  },
  directives: {
    focus: {
      mounted(el, binding) {
        // 检查是否需要聚焦
        if (binding.value !== false) {
          // 在下一个tick聚焦，确保DOM已渲染
          this.$nextTick(() => {
            el.focus();
          });
        }
      },
      updated(el, binding) {
        // 当绑定值更新时，根据新值决定是否聚焦
        if (binding.value !== false) {
          this.$nextTick(() => {
            el.focus();
          });
        }
      }
    }
  }
}
</script>

<style scoped>
.focus-directive-demo {
  max-width: 500px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.input-group input {
  width: 100%;
  padding: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

.input-group input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.3);
}

button {
  margin-top: 10px;
  padding: 10px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

button:hover {
  background-color: #359c6d;
}
</style>