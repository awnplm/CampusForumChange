<template>
  <svg
    class="wave-decoration"
    :class="[size]"
    xmlns="http://www.w3.org/2000/svg"
    viewBox="0 0 1440 60"
    preserveAspectRatio="none"
  >
    <path
      d="M0,30 C360,60 720,0 1440,30 L1440,60 L0,60 Z"
      fill="var(--el-color-primary-light-7)"
      opacity="0.15"
    />
    <path
      d="M0,40 C240,55 480,35 720,45 C960,55 1200,35 1440,45 L1440,60 L0,60 Z"
      fill="var(--el-color-primary-light-5)"
      opacity="0.1"
    />
  </svg>
</template>

<script setup>
defineProps({
  size: {
    type: String,
    default: 'md'
  }
})
</script>

<style scoped>
.wave-decoration {
  display: block;
  width: 100%;
  line-height: 0;
}
.sm { height: 20px; }
.md { height: 40px; }
.lg { height: 60px; }
</style>
