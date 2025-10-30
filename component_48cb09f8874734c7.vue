<template>
  <div>
    <h1>Data Loaded:</h1>
    <div v-if="loading">Loading...</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      data: [],
      loading: true
    }
  },
  async created() {
    // Simulate API call to load data
    try {
      // This is just a simulation - in a real app, you'd fetch from an actual API
      const response = await new Promise(resolve => {
        setTimeout(() => {
          resolve([
            { id: 1, name: 'Item 1' },
            { id: 2, name: 'Item 2' },
            { id: 3, name: 'Item 3' }
          ])
        }, 1000)
      })
      this.data = response
    } catch (error) {
      console.error('Error loading data:', error)
    } finally {
      this.loading = false
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b983;
}
</style>