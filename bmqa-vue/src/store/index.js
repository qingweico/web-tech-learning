import Vue from 'vue'
import Vuex from 'vuex'
import chat from './modules/chat'
import settings from './modules/settings'

Vue.use(Vuex)

export default new Vuex.Store({
  modules: {
    chat,
    settings
  }
})

