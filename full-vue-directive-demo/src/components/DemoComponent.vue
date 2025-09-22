<template>
  <div class="demo-container">
    <h2>Vue 自定义指令演示</h2>
    <p>下面的第一个输入框在页面加载时会自动聚焦：</p>
    <input v-focus class="input-field" placeholder="我是被聚焦的输入框" />
    
    <p>下面的输入框是普通的，不会自动聚焦：</p>
    <input class="input-field" placeholder="我是普通的输入框" />

    <p>点击下面的按钮，可以动态地为第三个输入框添加或移除聚焦指令：</p>
    <button @click="toggleDirective" class="toggle-button">
      {{ hasDirective ? '移除指令' : '添加指令' }} (作用于第三个输入框)
    </button>
    <br>
    <input ref="toggleInput" class="input-field" placeholder="我可以通过按钮控制是否聚焦" />
  </div>
</template>

<script>
import { ref, nextTick } from 'vue';
// 局部导入指令以供动态使用
import focusDirective from '@/directives/focusDirective';

export default {
  name: 'DemoComponent',
  setup() {
    const toggleInput = ref(null);
    const hasDirective = ref(false);
    let directiveInstance = null;

    const toggleDirective = async () => {
      if (hasDirective.value) {
        // 移除指令的逻辑：这里我们简单地销毁它
        if (directiveInstance && directiveInstance.unbind) {
          directiveInstance.unbind(toggleInput.value);
        }
        hasDirective.value = false;
      } else {
        // 添加指令的逻辑
        // 调用指令的 mounted 钩子来模拟添加
        focusDirective.mounted(toggleInput.value);
        hasDirective.value = true;
      }
    };

    return {
      toggleInput,
      hasDirective,
      toggleDirective
    };
  }
}
</script>

<style scoped>
.demo-container {
  max-width: 600px;
  margin: 20px auto;
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 8px;
  font-family: Arial, sans-serif;
}

.input-field {
  width: 100%;
  padding: 10px;
  margin: 10px 0 20px 0;
  box-sizing: border-box;
  border: 1px solid #999;
  border-radius: 4px;
}

.toggle-button {
  padding: 10px 15px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.toggle-button:hover {
  background-color: #0056b3;
}
</style>