import { createApp } from 'vue'
import DemoComponent from '../components/DemoComponent.vue'
import focusDirective from '../directives/focusDirective'

const app = createApp(DemoComponent)

// 全局注册自定义指令
app.directive('focus', focusDirective)

app.mount('#app')