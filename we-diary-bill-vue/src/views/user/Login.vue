<template>
  <main class="login-page">
    <div class="login-card">
      <div class="brand-panel">
        <div class="brand-icon" aria-hidden="true"><a-icon type="book" /></div>
        <div class="brand-copy">
          <div class="brand-name">蓝色时光</div>
          <p>记录日常账单与观影时光</p>
        </div>
      </div>

      <section class="login-panel" aria-labelledby="login-heading">
        <header class="login-heading">
          <h1 id="login-heading">欢迎回来</h1>
          <p>使用你的账号登录</p>
        </header>

        <a-form layout="vertical" :form="form" class="login-form" @submit.prevent="handleSubmit">
          <a-form-item label="用户名" html-for="username">
            <a-input
              v-decorator="['username', validatorRules.username]"
              id="username"
              autocomplete="username"
              placeholder="请输入用户名"
            >
              <a-icon slot="prefix" type="user" />
            </a-input>
          </a-form-item>

          <a-form-item label="密码" html-for="password">
            <a-input
              v-decorator="['password', validatorRules.password]"
              id="password"
              type="password"
              autocomplete="current-password"
              placeholder="请输入密码"
            >
              <a-icon slot="prefix" type="lock" />
            </a-input>
          </a-form-item>

          <a-form-item class="remember-item">
            <a-checkbox v-model="rememberMe">自动登录</a-checkbox>
            <router-link class="recovery-link" :to="{ name: 'alteration' }">忘记密码</router-link>
          </a-form-item>

          <a-button type="primary" html-type="submit" class="login-button" :loading="loginBtn" :disabled="loginBtn">
            登录
          </a-button>
        </a-form>
      </section>
    </div>
  </main>
</template>

<script>
import Vue from 'vue'
import { isNavigationFailure, NavigationFailureType } from 'vue-router'
import { mapActions } from 'vuex'
import { ACCESS_TOKEN } from '@/store/mutation-types'
import { encryption, getEncryptedString } from '@/utils/encryption/aesEncrypt'
import { timeFix } from '@/utils/util'

export default {
  data() {
    return {
      loginBtn: false,
      rememberMe: true,
      form: this.$form.createForm(this),
      encryptedString: {
        key: '',
        iv: '',
      },
      validatorRules: {
        username: {
          rules: [{ required: true, message: '请输入用户名!' }],
        },
        password: {
          rules: [{ required: true, message: '请输入密码!' }],
        },
      },
    }
  },
  created() {
    Vue.ls.remove(ACCESS_TOKEN)
    this.$nextTick(() => {
      this.form.setFieldsValue({ username: this.$route.params.username })
    })
    getEncryptedString().then((data) => {
      this.encryptedString = data
    })
  },
  methods: {
    ...mapActions(['Login']),

    handleSubmit() {
      if (this.loginBtn) return

      this.loginBtn = true
      this.form.validateFields(['username', 'password'], { force: true }, (err, values) => {
        if (err) {
          this.loginBtn = false
          return
        }

        const { username, password } = values
        const { key, iv } = this.encryptedString
        this.Login({
          username,
          password: encodeURI(encryption(password, key, iv)),
          remember_me: this.rememberMe,
        })
          .then(() => this.loginSuccess())
          .catch((error) => this.requestFailed(error))
      })
    },

    loginSuccess() {
      this.loginBtn = false
      this.$router.push({ path: '/' }).catch((error) => {
        if (!isNavigationFailure(error, NavigationFailureType.redirected)) {
          this.$notification.error({
            message: '页面跳转失败',
            description: error.message,
          })
        }
      })
      this.$notification.success({
        message: '欢迎',
        description: `${timeFix()}，欢迎回来`,
      })
    },

    requestFailed(err) {
      this.$notification.error({
        message: '登录失败',
        description: ((err.response || {}).data || {}).message || err.message || '请求出现错误，请稍后再试',
        duration: 4,
      })
      this.loginBtn = false
    },
  },
}
</script>

<style scoped>
.recovery-link {
  float: right;
}

.login-page {
  display: grid;
  place-items: center;
  min-height: 100vh;
  padding: 32px 24px;
  background: radial-gradient(ellipse at 12% 10%, #dce9ff, transparent 58%),
    radial-gradient(ellipse at 95% 95%, #dcecf4, transparent 55%), #f3f6fb;
  color: #12213d;
}

.login-card {
  display: grid;
  grid-template-columns: 1.05fr 1fr;
  width: 100%;
  max-width: 920px;
  overflow: hidden;
  border: 1px solid #fff;
  border-radius: 26px;
  background: #fff;
  box-shadow: 0 24px 70px rgba(33, 65, 117, .14);
}

.brand-panel {
  position: relative;
  isolation: isolate;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  align-items: flex-start;
  overflow: hidden;
  padding: 42px;
  background: radial-gradient(ellipse at 110% 10%, #4578ef, transparent 68%),
    linear-gradient(145deg, #163267, #214db2);
  color: #fff;
}

.brand-panel::before,
.brand-panel::after {
  position: absolute;
  z-index: -1;
  border-radius: 50%;
  pointer-events: none;
  content: '';
}

.brand-panel::before {
  top: 36px;
  right: -60px;
  width: 300px;
  height: 300px;
  background: linear-gradient(145deg, #96c9ff, #4576e4 63%, #2c50ab);
  box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .24);
}

.brand-panel::after {
  top: 74px;
  right: -105px;
  width: 420px;
  height: 210px;
  border: 1px solid rgba(204, 227, 255, .48);
  transform: rotate(-28deg);
}

.brand-icon {
  display: grid;
  place-items: center;
  width: 50px;
  height: 50px;
  border: 1px solid rgba(255, 255, 255, .3);
  border-radius: 15px;
  background: rgba(255, 255, 255, .12);
  font-size: 23px;
}

.brand-name {
  font-size: 42px;
  font-weight: 700;
  letter-spacing: .04em;
  line-height: 1.2;
}

.brand-copy p {
  margin: 12px 0 0;
  color: #e1edff;
  font-size: 15px;
}

.login-panel {
  padding: 54px 52px;
}

.login-heading {
  margin-bottom: 30px;
}

.login-heading h1 {
  margin: 0 0 8px;
  color: inherit;
  font-size: 32px;
  font-weight: 700;
  line-height: 1.25;
}

.login-heading p {
  margin: 0;
  color: #63718a;
}

.login-form .ant-form-item {
  margin-bottom: 18px;
}

.login-form /deep/ .ant-form-item-label {
  padding-bottom: 6px;
  line-height: 1.5;
}

.login-form /deep/ .ant-form-item-label > label {
  color: #263752;
  font-weight: 600;
}

.login-form /deep/ .ant-form-item-label > label::after {
  display: none;
}

.login-form /deep/ .ant-input {
  height: 48px;
  padding-left: 42px;
  border-color: #d5deed;
  border-radius: 10px;
  background: #f8faff;
  color: #12213d;
  font-size: 16px;
}

.login-form /deep/ .ant-input-prefix {
  left: 15px;
  color: #5e7197;
}

.login-form /deep/ .ant-input::placeholder {
  color: #65738a;
}

.login-form /deep/ .ant-input:focus {
  border-color: #345ed0;
  box-shadow: 0 0 0 3px rgba(52, 94, 208, .15);
}

.login-form /deep/ .has-error .ant-input {
  border-color: #d9363e;
}

.login-form .remember-item {
  margin-bottom: 20px;
}

.login-button {
  width: 100%;
  height: 48px;
  border-color: #2854c5;
  border-radius: 10px;
  background: #2854c5;
  font-size: 16px;
  font-weight: 600;
}

.login-button:hover,
.login-button:focus {
  border-color: #1e42a3;
  background: #1e42a3;
}

.login-button:focus-visible {
  outline: 3px solid #6e91f0;
  outline-offset: 3px;
}

.login-button:disabled {
  border-color: #d5deed;
  background: #edf2fb;
  color: #53698e;
}

@media (max-width: 760px) {
  .login-page {
    padding: 20px 16px;
  }

  .login-card {
    grid-template-columns: minmax(0, 1fr);
    max-width: 460px;
    border-radius: 20px;
  }

  .brand-panel {
    flex-direction: row;
    justify-content: flex-start;
    align-items: center;
    gap: 14px;
    padding: 24px;
  }

  .brand-panel::before {
    top: -70px;
    right: -52px;
    width: 180px;
    height: 180px;
  }

  .brand-panel::after {
    top: -30px;
    right: -75px;
    width: 225px;
    height: 100px;
  }

  .brand-icon {
    flex: 0 0 44px;
    height: 44px;
  }

  .brand-name {
    font-size: 25px;
  }

  .brand-copy p {
    margin-top: 5px;
    font-size: 13px;
  }

  .login-panel {
    padding: 28px 24px 32px;
  }

  .login-heading {
    margin-bottom: 24px;
  }
}
</style>
