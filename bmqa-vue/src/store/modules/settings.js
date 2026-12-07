import api, { GET_MODELS_URL } from '@/api'

const state = {
  selectedModel: '',
  availableModels: [],
  showReasoning: false
}

const mutations = {
  updateSettings(state, settings) {
    const allowedKeys = Object.keys(state)
    Object.keys(settings).forEach(key => {
      if (allowedKeys.includes(key) && settings[key] !== undefined) {
        state[key] = settings[key]
      }
    })
  }
}

const actions = {
  async fetchModels({ commit, state }) {
    const response = await api.get(GET_MODELS_URL);
    const models = response.data;
    if (response.msg !== 'success' || !Array.isArray(models) || !models.length) {
      throw new Error('未获取到可用模型');
    }
    const selectedModel = models.includes(state.selectedModel) ? state.selectedModel : models[0];
    commit('updateSettings', { availableModels: models, selectedModel });
  }
}

export default {
  namespaced: true,
  state,
  mutations,
  actions
}

