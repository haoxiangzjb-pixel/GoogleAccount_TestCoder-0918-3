import { createApp } from 'vue'
import FocusDirectiveDemo from './FocusDirective.vue'
import focusDirective from './directives/focusDirective'

const app = createApp(FocusDirectiveDemo)

// Register the custom directive globally
app.directive('focus', focusDirective)

app.mount('#app')