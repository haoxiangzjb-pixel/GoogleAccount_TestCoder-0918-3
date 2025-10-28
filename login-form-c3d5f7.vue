<template>
  <div class="login-form">
    <form @submit.prevent="onSubmit" class="form-container">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          :class="{ 'error': errors.email }"
          required
        />
        <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          :class="{ 'error': errors.password }"
          required
        />
        <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
      </div>
      
      <button type="submit" :disabled="loading" class="submit-btn">
        {{ loading ? 'Загрузка...' : 'Войти' }}
      </button>
      
      <div v-if="errorMessage" class="error-message error-global">
        {{ errorMessage }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      errors: {},
      loading: false,
      errorMessage: ''
    }
  },
  methods: {
    validateForm() {
      const errors = {}
      
      if (!this.email) {
        errors.email = 'Email обязателен'
      } else if (!/\S+@\S+\.\S+/.test(this.email)) {
        errors.email = 'Email некорректен'
      }
      
      if (!this.password) {
        errors.password = 'Пароль обязателен'
      } else if (this.password.length < 6) {
        errors.password = 'Пароль должен быть не менее 6 символов'
      }
      
      this.errors = errors
      return Object.keys(errors).length === 0
    },
    async onSubmit() {
      if (!this.validateForm()) {
        return
      }
      
      this.loading = true
      this.errorMessage = ''
      
      try {
        // Simulate API call
        await new Promise(resolve => setTimeout(resolve, 1500))
        
        // Here you would typically make an API call to authenticate
        console.log('Login attempt with:', { email: this.email, password: this.password })
        
        // For demo purposes, let's assume login is successful if email is "admin@example.com"
        if (this.email === 'admin@example.com' && this.password === 'password') {
          alert('Успешный вход!')
          // In a real app, you would redirect or update app state here
        } else {
          this.errorMessage = 'Неверный email или пароль'
        }
      } catch (error) {
        this.errorMessage = 'Произошла ошибка при входе'
      } finally {
        this.loading = false
      }
    }
  }
}
</script>

<style scoped>
.login-form {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.form-container {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #555;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

input.error {
  border-color: #e74c3c;
}

.error-message {
  color: #e74c3c;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: block;
}

.error-global {
  margin-top: 1rem;
  padding: 0.75rem;
  background-color: #ffeaea;
  border: 1px solid #e74c3c;
  border-radius: 4px;
  text-align: center;
}

.submit-btn {
  width: 100%;
  padding: 0.75rem;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.3s;
}

.submit-btn:hover:not(:disabled) {
  background-color: #2980b9;
}

.submit-btn:disabled {
  background-color: #bdc3c7;
  cursor: not-allowed;
}
</style>