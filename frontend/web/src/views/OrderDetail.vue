<template>
  <div class="order-detail">
    <h1>订单详情</h1>
    <p>订单ID: {{ $route.params.id }}</p>
  </div>
</template>

<script setup lang="ts">
</script>

<style scoped>
.order-detail {
  padding: 40px;
}
</style>
