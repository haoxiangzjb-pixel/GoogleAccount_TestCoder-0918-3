// 全局注册Vue自定义聚焦指令
// 这个文件展示了如何在Vue应用中全局注册自定义指令

import { createApp } from 'vue';

// 定义聚焦指令
const focusDirective = {
  mounted(el, binding) {
    // 检查是否传递了参数来决定是否聚焦
    if (binding.value !== false) {
      // 等待下一个tick确保DOM已更新
      setTimeout(() => {
        el.focus();
        
        // 如果指定了选择所有文本，则选择所有文本
        if (binding.arg === 'select') {
          el.select();
        }
        
        // 如果提供了偏移量参数，可以设置光标位置
        if (typeof binding.value === 'number') {
          el.setSelectionRange(binding.value, binding.value);
        }
      }, 0);
    }
  },
  updated(el, binding) {
    // 在更新时也处理聚焦逻辑
    if (binding.value) {
      setTimeout(() => el.focus(), 0);
    }
  }
};

// 示例：如何在Vue应用中使用
/*
const app = createApp(App);
app.directive('focus', focusDirective); // 全局注册
*/

// 导出指令以供按需导入使用
export default {
  install(app) {
    app.directive('focus', focusDirective);
  }
};

// 使用示例:
/*
<template>
  <div>
    <input v-focus type="text" placeholder="自动聚焦" />
    <input v-focus="false" type="text" placeholder="不聚焦" />
    <input v-focus arg="select" type="text" placeholder="聚焦并选择全部文本" />
    <input v-focus="1" type="text" value="光标在位置1" />
  </div>
</template>
*/