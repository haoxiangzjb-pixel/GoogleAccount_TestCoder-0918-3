import { createApp } from 'vue'
import FocusDemo from './components/FocusDemo.vue'
import vFocus from './directives/vFocus'

const app = createApp(FocusDemo)

// 全局注册自定义指令 v-focus
app.directive('focus', vFocus)

app.mount('#app')