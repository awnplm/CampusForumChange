<template>
  <div id="app">
    <router-view v-slot="{ Component }">
      <Transition name="wave-fade" mode="out-in">
        <component :is="Component" />
      </Transition>
    </router-view>
  </div>
</template>

<script setup>
</script>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen',
    'Ubuntu', 'Cantarell', 'Fira Sans', 'Droid Sans', 'Helvetica Neue',
    sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  background-color: #f0f8ff;
}

#app {
  min-height: 100vh;
}

a {
  text-decoration: none;
  color: inherit;
}

/* 路由过渡动画 */
.wave-fade-enter-active,
.wave-fade-leave-active {
  transition: opacity 0.25s ease, transform 0.25s ease;
}

.wave-fade-enter-from {
  opacity: 0;
  transform: translateY(12px);
}

.wave-fade-leave-to {
  opacity: 0;
  transform: translateY(-8px);
}
</style>
