<template>
  <main class="recovery">
    <a-card title="找回密码" :bordered="false" class="recovery-card">
      <p>请联系系统管理员重置密码。</p>
      <router-link :to="{ name: 'login' }">返回登录</router-link>
    </a-card>
  </main>
</template>

<style scoped>
.recovery {
  display: grid;
  place-items: center;
  min-height: 100vh;
  padding: 24px;
}

.recovery-card {
  width: 100%;
  max-width: 420px;
}
</style>
