<template>
  <div id="app">
    <p>这是一个普通的输入框: <input type="text" /></p>
    <p>这是一个使用了 v-focus 指令的输入框: <input type="text" v-focus /></p>
  </div>
</template>

<script>
// 引入自定义指令
import focusDirective from './directives/focus';

export default {
  name: 'App',
  directives: {
    focus: focusDirective
  }
}
</script>