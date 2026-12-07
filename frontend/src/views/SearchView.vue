<template>
  <section>
    <h1>Поиск изданий</h1>
    <input v-model="q" placeholder="Название, автор или ISBN" @keyup.enter="search" />
    <ul>
      <li v-for="b in books" :key="b.id">
        {{ b.title }} — доступно: {{ b.available }}, в очереди: {{ b.queue }}
      </li>
    </ul>
  </section>
</template>

<script setup>
import { ref } from 'vue'
const q = ref('')
const books = ref([])
async function search() {
  const r = await fetch(`/api/books?q=${encodeURIComponent(q.value)}`)
  books.value = await r.json()
}
</script>
