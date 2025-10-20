<template>
  <div class="container">
    <h1>Vue 自定义聚焦指令演示</h1>
    
    <div class="demo-section">
      <h3>基础聚焦指令</h3>
      <input 
        v-focus 
        type="text" 
        placeholder="这个输入框会自动获得焦点" 
      />
    </div>
    
    <div class="demo-section">
      <h3>条件聚焦指令</h3>
      <button @click="shouldFocus = !shouldFocus">
        切换聚焦状态: {{ shouldFocus ? '开启' : '关闭' }}
      </button>
      <input 
        v-focus="shouldFocus"
        type="text" 
        placeholder="根据条件决定是否聚焦" 
      />
    </div>
    
    <div class="demo-section">
      <h3>聚焦并选择全部文本</h3>
      <input 
        v-focus:select
        type="text" 
        value="这段文字会被选中"
      />
    </div>
    
    <div class="demo-section">
      <h3>聚焦并设置光标位置</h3>
      <input 
        v-focus="3"
        type="text" 
        value="光标在第3位"
      />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  data() {
    return {
      shouldFocus: true
    }
  },
  directives: {
    focus: {
      mounted(el, binding) {
        // 处理不同的绑定值
        if (binding.value === false) {
          return; // 如果值为false，则不聚焦
        }
        
        // 等待DOM更新完成
        this.$nextTick(() => {
          el.focus();
          
          // 如果是修饰符 select，则选择全部文本
          if (binding.arg === 'select') {
            el.select();
          }
          
          // 如果值是数字，则设置光标位置
          if (typeof binding.value === 'number') {
            el.setSelectionRange(binding.value, binding.value);
          }
        });
      },
      updated(el, binding) {
        // 当绑定值更新时也处理聚焦逻辑
        if (binding.value && binding.value !== false) {
          this.$nextTick(() => {
            el.focus();
            
            if (binding.arg === 'select') {
              el.select();
            }
            
            if (typeof binding.value === 'number') {
              el.setSelectionRange(binding.value, binding.value);
            }
          });
        }
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.demo-section {
  margin: 30px 0;
  padding: 20px;
  border: 1px solid #eee;
  border-radius: 8px;
}

h1 {
  text-align: center;
  color: #333;
}

h3 {
  margin-top: 0;
  color: #555;
}

input {
  width: 100%;
  padding: 12px;
  margin: 10px 0;
  border: 2px solid #ddd;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

input:focus {
  border-color: #007bff;
  outline: none;
  box-shadow: 0 0 5px rgba(0, 123, 255, 0.3);
}

button {
  padding: 10px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover {
  background-color: #0069d9;
}
</style>