<template>
  <div class="login-container">
    <form @submit.prevent="onSubmit" class="login-form">
      <h2>Вход</h2>
      <div class="form-group">
        <label for="email">Email:</label>
        <input
          id="email"
          v-model="email"
          type="email"
          :class="{ 'error': v$.email.$error }"
          @blur="v$.email.$touch"
        />
        <span v-if="v$.email.$error" class="error-message">{{ v$.email.$error }}</span>
      </div>
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input
          id="password"
          v-model="password"
          type="password"
          :class="{ 'error': v$.password.$error }"
          @blur="v$.password.$touch"
        />
        <span v-if="v$.password.$error" class="error-message">{{ v$.password.$error }}</span>
      </div>
      <button type="submit" :disabled="v$.$invalid">Войти</button>
    </form>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useVuelidate } from '@vuelidate/core';
import { required, email, minLength } from '@vuelidate/validators';

const email = ref('');
const password = ref('');

const rules = {
  email: { required, email },
  password: { required, minLength: minLength(6) }
};

const v$ = useVuelidate(rules, { email, password });

const onSubmit = async () => {
  v$.value.$touch();
  if (!v$.value.$invalid) {
    // Логика для отправки данных формы
    console.log('Форма валидна!', { email: email.value, password: password.value });
    // Пример: вызов API для аутентификации
    // const response = await loginAPI({ email: email.value, password: password.value });
  }
};
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f0f2f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 0.5rem;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

input.error {
  border-color: red;
}

.error-message {
  color: red;
  font-size: 0.8rem;
  margin-top: 0.25rem;
  display: block;
}

button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 1rem;
}

button:disabled {
  background-color: #cccccc;
  cursor: not-allowed;
}
</style>