import Vue from 'vue'
import {
  CHAT_DOCQA_STOP_URL,
  CHAT_SUBMIT_URL,
  GET_DIALOG_LIST_URL,
  GET_DIALOG_DETAIL_URL,
  SAVE_HISTORY,
  LIKE_DIALOG,
  DISLIKED_DIALOG,
  DELETE_DIALOG_Meg,
  GET_MAX_QA_INDEX_URL
} from '@/api'
import api from '@/api'
import { markdownService } from '@/utils/markdownService'

const state = {
  currentChat: {
    dialog_id: generateUUID(),
    title: '新对话',
    question_list: [],
    selected_model: '',
    created_at: new Date().toISOString()
  },
  recentChats: [],
  // 对话列表
  chatList: [],
  // 当前对话ID
  currentChatId: null,
  // 添加新的状态
  isSubmitting: false,
  streamingStates: {},
  // 添加强制中断标记
  forcedStopIndexes: {}
}

const mutations = {
  updateCurrentChat(state, chat) {
    state.currentChat = chat
  },
  // 设置对话列表
  setChatList(state, chatList) {
    state.chatList = chatList;
  },
  // 设置当前对话ID
  setCurrentChatId(state, id) {
    state.currentChatId = id;
  },
  updateAnswerStreamId(state, { index, streamId }) {
    if (index >= 0 && index < state.currentChat.question_list.length) {
      // 确保该字段变成响应式的
      Vue.set(state.currentChat.question_list[index], 'streamId', streamId);
    }
  },
  // 添加新的 mutations
  setSubmitting(state, isSubmitting) {
    state.isSubmitting = isSubmitting;
  },

  setStreaming(state, { index, isStreaming }) {
    Vue.set(state.streamingStates, index, isStreaming);
  },

  // 添加强制中断标记的mutation
  setForcedStop(state, { index, isForcedStop }) {
    Vue.set(state.forcedStopIndexes, index, isForcedStop);
  },

  addQuestion(state, { question, attachments = [], modelType, liked, disliked, qaIndex }) {
    // 确保只包含必要的文件信息，不带任何会话状态
    const sanitizedAttachments = attachments.map(att => ({
      fileName: att.fileName || att.name,
      fileOSSID: att.fileOSSID || att.ossId,
      type: att.type || 'file',
      content: att.content || ''
    }));

    const questionList = Array.isArray(state.currentChat.question_list)
        ? state.currentChat.question_list
        : [];
    const resolvedQaIndex = Number.isFinite(qaIndex)
        ? qaIndex
        : questionList.reduce((max, qa) => {
      const currentIndex = parseInt(qa.qa_index) || 0;
      return Math.max(max, currentIndex);
    }, -1) + 1;

    const newQuestion = {
      dialogId: state.currentChat.dialog_id,
      qa_index: resolvedQaIndex,
      question,
      attachments: sanitizedAttachments,
      rawMarkdown: '', // 原始markdown文本
      renderedHtml: '', // 渲染后的HTML
      thinkingContent: '', // 思考内容
      thinkingHtml: '', // 思考内容的HTML渲染
      sources: [],
      streamId: null,
      created_at: new Date().toISOString(),
      modelType,
      liked,
      disliked,
      isStreaming: false // 是否正在流式输出
    }

    if (!state.currentChat.question_list) {
      Vue.set(state.currentChat, 'question_list', [])
    }

    state.currentChat.question_list.push(newQuestion)
  },

  updateQuestionContent(state, { index, rawMarkdown, renderedHtml, thinkingContent, thinkingHtml }) {
    if (index >= 0 && index < state.currentChat.question_list.length) {
      const qa = state.currentChat.question_list[index];
      // 使用Vue.set确保响应式更新
      Vue.set(qa, 'rawMarkdown', rawMarkdown);
      Vue.set(qa, 'renderedHtml', renderedHtml);
      if (thinkingContent !== undefined) {
        Vue.set(qa, 'thinkingContent', thinkingContent);
      }
      if (thinkingHtml !== undefined) {
        Vue.set(qa, 'thinkingHtml', thinkingHtml);
      }

      // 强制触发整个列表的响应式更新
      state.currentChat.question_list.splice(index, 1, { ...qa });

    } else {
      console.error('updateQuestionContent: 无效的index', index, '列表长度:', state.currentChat.question_list.length);
    }
  },


  createNewChat(state) {
    const newChat = {
      dialog_id: generateUUID(),
      title: '新对话',
      created_at: new Date().toISOString(),
      updated_at: new Date().toISOString(),
      question_list: [],
      selected_model: state.currentChat.selected_model
    };

    state.currentChat = newChat;
    state.currentChatId = newChat.dialog_id;
  },

  // 修改设置对话详情的 mutation
  setDialogDetail(state, { dialogId, detail }) {
    // 确保 detail 是数组
    const qaList = Array.isArray(detail) ? detail : [];

    // 更新当前对话
    state.currentChat = {
      dialog_id: dialogId,
      title: '历史对话',
      question_list: qaList.map(qa => {
        // 处理附件名称，去掉随机数前缀
        const attachmentNames = Array.isArray(qa.attachments) ? qa.attachments : qa.attachment_names ? qa.attachment_names.split(',').map(name => {
          const parts = name.split('_');
          return {
            fileName: parts.slice(1).join('_'), // 去掉随机数前缀，保留原始文件名
            type: 'file'
          };
        }) : [];

        // 处理liked和disliked状态
        const liked = qa.liked === 'true' || qa.liked === true;
        const disliked = qa.disliked === 'true' || qa.disliked === true;


        return {
          dialogId: dialogId,
          qa_index: qa.qaIndex !== undefined && qa.qaIndex !== null ? qa.qaIndex : '',
          question: qa.question || '',
          rawMarkdown: qa.answer || '', // 将后端返回的answer作为rawMarkdown
          renderedHtml: qa.answer ? markdownService.render(qa.answer) : '', // 实时渲染
          thinkingContent: qa.reasoning || '', // 思考内容（从reasoning字段获取）
          thinkingHtml: qa.reasoning ? markdownService.render(qa.reasoning) : '', // 思考内容的HTML渲染
          liked: liked,
          disliked: disliked,
          attachments: attachmentNames,
          modelType: qa.modelType || '',
          created_at: new Date().toISOString(),
          isStreaming: false // 历史数据默认不是流式状态
        };
      }),

      selected_model: state.currentChat.selected_model,
      created_at: new Date().toISOString(),
      updated_at: new Date().toISOString()
    };
    state.currentChatId = dialogId;
  }
}

const activeGenerations = new Map();

const actions = {
  async submitQuestion({ commit, state, dispatch, rootState }, { question, attachments = [], showReasoning = false, modelType }) {
    console.log('submitQuestion,state=', state)
    if (!question.trim() && attachments.length === 0) return;
    const currentQuestionIndex = state.currentChat.question_list.length;

    const dialogId = state.currentChat.dialog_id || state.currentChat.id;

    let nextQaIndex = 0;
    try {
      const response = await api.get(GET_MAX_QA_INDEX_URL, {
        params: {
          dialogId,
        }
      });
      const backendMax = Number(response?.data?.maxQaIndex);
      nextQaIndex = Number.isFinite(backendMax) ? backendMax + 1 : 0;
      console.log('获取最大qaIndex,backendMax=', backendMax + ", nextQaIndex=" + nextQaIndex)
    } catch (error) {
      console.error('获取最大qaIndex失败:', error);
      const questionList = Array.isArray(state.currentChat.question_list)
          ? state.currentChat.question_list
          : [];
      const localMax = questionList.reduce((max, qa) => {
        const currentIndex = parseInt(qa.qa_index) || 0;
        return Math.max(max, currentIndex);
      }, -1);
      nextQaIndex = localMax + 1;
      console.log('获取最大qaIndex失败,localMax=', localMax + ", nextQaIndex=" + nextQaIndex)
    }

    if ((state.currentChat.dialog_id || state.currentChat.id) !== dialogId) return;
    // 立即添加用户问题，不等待后端响应
    commit('addQuestion', {
      question,
      attachments,
      modelType: modelType || state.currentChat.selected_model,
      liked: false,
      disliked: false,
      qaIndex: nextQaIndex
    });

    let questionSnapshot = state.currentChat.question_list[currentQuestionIndex];
    let generation;
    // 设置加载状态
    commit('setSubmitting', true);

    // 设置流式状态
    commit('setStreaming', {
      index: currentQuestionIndex,
      isStreaming: true
    });

    // 确保没有旧的 streamId 被使用
    commit('updateAnswerStreamId', {
      index: currentQuestionIndex,
      streamId: null
    });

    try {

      // 准备请求数据，注意参数名要与后端匹配
      const requestData = {
        qa_index: nextQaIndex,
        question: question,
        attachments: attachments.map(att => ({
          fileName: att.fileName,
          fileOSSID: att.fileOSSID
        })),
        modelType: modelType || state.currentChat.selected_model,
        dialogId,
        showReasoning: showReasoning
      };

      generation = { requestData, controller: new AbortController(), stopped: false };
      activeGenerations.set(dialogId, generation);

      const response = await fetch(CHAT_SUBMIT_URL, {
        signal: generation.controller.signal,
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'text/event-stream'
        },
        body: JSON.stringify(requestData)
      });

      // 检查HTTP响应状态
      if (!response.ok) {
        throw new Error(`HTTP ${response.status}: ${response.statusText}`);
      }

      console.log('开始读取响应流...');

      // 获取响应的读取器
      const reader = response.body.getReader();
      let decoder = new TextDecoder();
      let rawMarkdown = ''; // 存储完整的markdown文本
      let thinkingContent = ''; // 存储思考内容
      let buffer = ''; // 用于存储不完整的数据
      let isInThinking = false; // 是否正在解析思考内容

      while (true) {
        const { value, done } = await reader.read();
        if (done) throw new Error('回答流提前结束');

        const text = decoder.decode(value, { stream: true });
        buffer = (buffer + text).replace(/\r\n/g, '\n');

        // 按 event 边界拆分（两个换行）
        const events = buffer.split('\n\n');

        // 保留最后一个不完整 event
        buffer = events.pop() || '';

        for (const event of events) {
          const lines = event.split('\n');

          for (const line of lines) {
            if(!line.startsWith('data:')) continue;
            const content = line.slice(5).replaceAll("__NL__", "\n"); // 保留原始内容

            // console.log('content=', JSON.stringify(content)) // 查看原始内容，包含转义字符
            try {
              if (content) {
                // 检查是否是统计信息，如果是则忽略
                if (content == 'DONE') {
                  // 读取到token了，代表流式结束更新流式状态
                  commit('setStreaming', {
                    index: currentQuestionIndex,
                    isStreaming: false
                  });

                  // 流式生成完成时保存历史记录
                  const currentQuestion = questionSnapshot;
                  console.log('流式生成完成，保存历史记录，当前问题数据:', currentQuestion);

                  try {
                    await dispatch('saveHistory', { questionData: currentQuestion });
                  } catch (error) {
                    console.error('保存历史记录失败:', error);
                  }

                  return { success: true };
                }
                // 模型报错处理
                if(content == '500'){
                  // 显示统一的错误提示
                  if (window.Vue && window.Vue.prototype.$message) {
                    window.Vue.prototype.$message.error('大模型接口报错，请稍后重试！');
                  }

                  // 设置流式状态为结束
                  commit('setStreaming', {
                    index: currentQuestionIndex,
                    isStreaming: false
                  });

                  // 设置提交状态为结束
                  commit('setSubmitting', false);

                  return { success: false, error: '大模型接口报错' };
                }

                // 处理思考内容标签
                let remainingContent = content;

                while (remainingContent) {
                  if (!isInThinking) {
                    // 寻找 <think> 标签
                    const thinkStart = remainingContent.indexOf('<think>');
                    if (thinkStart !== -1) {
                      // 将 <think> 前的所有内容添加到最终答案
                      if (thinkStart > 0) {
                        rawMarkdown += remainingContent.substring(0, thinkStart);
                      }
                      // 进入思考模式
                      isInThinking = true;
                      remainingContent = remainingContent.substring(thinkStart + 7); // 移除 <think>
                    } else {
                      // 没有 <think> 标签，所有内容都添加到最终答案
                      rawMarkdown += remainingContent;
                      break;
                    }
                  } else {
                    // 在思考模式中，寻找 </think> 标签
                    const thinkEnd = remainingContent.indexOf('</think>');
                    if (thinkEnd !== -1) {
                      // 将 </think> 前的所有内容添加到思考内容
                      thinkingContent += remainingContent.substring(0, thinkEnd);
                      // 退出思考模式
                      isInThinking = false;
                      remainingContent = remainingContent.substring(thinkEnd + 8); // 移除 </think>
                    } else {
                      // 没有 </think> 标签，所有内容都添加到思考内容
                      thinkingContent += remainingContent;
                      break;
                    }
                  }
                }

                // 实时渲染markdown
                const renderedHtml = markdownService.render(rawMarkdown);
                //去掉纯空白字符的情况
                const isThinkingContentValid = thinkingContent && thinkingContent.trim().length>0;
                const thinkingHtml = isThinkingContentValid ? markdownService.render(thinkingContent) : '';

                // 实时更新网页UI
                questionSnapshot = { ...questionSnapshot, rawMarkdown, thinkingContent };
                if ((state.currentChat.dialog_id || state.currentChat.id) !== dialogId) continue;
                commit('updateQuestionContent', {
                  index: currentQuestionIndex,
                  rawMarkdown,
                  renderedHtml,
                  thinkingContent: isThinkingContentValid ? thinkingContent : '',
                  thinkingHtml
                });
              }
            } catch (e) {
              console.error('处理数据时出错:', e);
            }
          }
        }
      }
    } catch (error) {
      if (generation && generation.stopped) {
        await dispatch('saveHistory', { questionData: questionSnapshot });
        return { success: true, stopped: true };
      }
      console.error('提交问题出错:', error.message);

      // 统一错误处理：显示提示并清理状态
      if (window.Vue && window.Vue.prototype.$message) {
        window.Vue.prototype.$message.error('连接失败，请稍后重试！');
      }

      // 清理流式状态
      commit('setStreaming', {
        index: currentQuestionIndex,
        isStreaming: false
      });

      // 清理提交状态
      commit('setSubmitting', false);

      return { success: false, error: error.message };
    } finally {
      if (activeGenerations.get(dialogId) === generation) activeGenerations.delete(dialogId);
      commit('setSubmitting', false);
    }
  },

  async stopGenerating({ state, commit }, index) {
    // 立即设置状态为不再生成，无论后端响应如何
    commit('setStreaming', {
      index: index,
      isStreaming: false
    });
    commit('setSubmitting', false);

    const dialogId = state.currentChat.dialog_id || state.currentChat.id;
    const generation = activeGenerations.get(dialogId);
    if (!generation) return;
    generation.stopped = true;
    generation.controller.abort();
    try {
      await fetch(CHAT_DOCQA_STOP_URL, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(generation.requestData)
      });
    } catch (error) {
      console.error('停止生成失败:', error);
    }
  },

  async saveFeedback({ dispatch, state }, feedbackData) {
    console.log("feedbackData", feedbackData)
    try {

      // 根据反馈类型选择不同的API和参数
      const isLike = feedbackData.type === 'like';
      const apiUrl = isLike ? LIKE_DIALOG : DISLIKED_DIALOG;

      // 获取当前状态
      const currentState = isLike ? feedbackData.currentLiked : feedbackData.currentDisliked;

      // 构造请求体
      const requestBody = {
        dialogId: feedbackData.dialog_id,
        qaIndex: feedbackData.qa_index,
      };

      // 根据当前状态设置新的状态值
      if (isLike) {
        requestBody.liked = !currentState;  // 如果当前是点赞状态，则取消点赞(false)，否则点赞(true)
      } else {
        requestBody.disliked = !currentState;  // 如果当前是点踩状态，则取消点踩(false)，否则点踩(true)
        // 如果是点踩，添加原因和自定义意见
        requestBody.reasons = feedbackData.reasons || [];
        requestBody.customFeedback = feedbackData.customFeedback || '';
      }

      // 发送请求到后端
      const response = await fetch(apiUrl, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(requestBody)
      });

      const result = await response.json();
      if (!response.ok || result.msg !== 'success') throw new Error(result.message || '保存反馈失败');

      return true;
    } catch (error) {
      console.error('保存反馈失败:', error);
      throw error;
    }
  },

  // 通用的保存历史记录方法
  async saveHistory({ dispatch }, { questionData, liked = null, disliked = null }) {
    try {


      // 构造后端需要的保存历史记录数据格式
      const historyData = {
        dialogId: questionData.dialogId,
        question: questionData.question,
        rawText: questionData.rawMarkdown || questionData.answer || '',
        reasoning: questionData.thinkingContent || '', // 思考内容
        qa_index: questionData.qa_index,
        modelType: questionData.modelType,
        attachments: questionData.attachments ? questionData.attachments.map(att => ({
          fileName: att.fileName || att.name || '',
          fileOSSID: att.fileOSSID || att.ossId
        })) : []
      };

      // 如果提供了 liked/disliked 状态，则添加到数据中
      if (liked !== null) {
        historyData.liked = liked;
      }
      if (disliked !== null) {
        historyData.disliked = disliked;
      }

      // console.log('保存历史记录请求体:', historyData);

      const saveResponse = await fetch(SAVE_HISTORY, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify(historyData)
      });

      const result = await saveResponse.json();
      if (!saveResponse.ok || result.msg !== 'success') throw new Error(result.message || '保存历史记录失败');

      // 刷新对话列表
      await dispatch('fetchDialogList');

      return result;
    } catch (error) {
      console.error('保存历史记录失败:', error);
      throw error;
    }
  },

  // 获取历史对话列表
  async fetchDialogList({ commit }) {
    try {
      const response = await api.get(GET_DIALOG_LIST_URL);

      if (response.msg === "success") {
        // 将返回的数据转换为前端需要的格式
        const formattedList = response.data.map(dialog => ({
          id: dialog.dialogId,
          title: dialog.title,
          created_at: dialog.update_at,
          updated_at: dialog.update_at,
          question_list: [],
          selected_model: ''
        }));

        commit('setChatList', formattedList);
        return formattedList;
      }
    } catch (error) {
      console.error('获取对话列表失败:', error);
      // 添加更详细的错误信息
      if (error.response) {
        console.error('错误响应数据:', error.response.data);
        console.error('错误状态码:', error.response.status);
      }
      throw error;
    }
  },

  // 添加 createNewChat action
  async createNewChat({ commit, dispatch }) {
    // 创建新对话
    commit('createNewChat');
    // 刷新对话列表
    try {
      await dispatch('fetchDialogList');
    } catch (error) {
      console.error('刷新对话列表失败:', error);
    }
  },

  // 添加获取对话详情的 action
  async fetchDialogDetail({ commit }, { dialogId }) {
    try {
      const response = await api.get(GET_DIALOG_DETAIL_URL, {
        params: {
          dialogId,
        }
      });
      // console.log("后端返回的详情", response.data)
      if (response.msg === "success") {
        // 确保返回的数据是数组
        const detail = Array.isArray(response.data) ? response.data : [];

        commit('setDialogDetail', {
          dialogId,
          detail
        });

        // 返回处理后的数据
        return detail;
      }
    } catch (error) {
      console.error('获取对话详情失败:', error);
      if (error.response) {
        console.error('错误响应数据:', error.response.data);
        console.error('错误状态码:', error.response.status);
      }
      throw error;
    }
  },

  async deleteQA({ state, commit, rootState }, { dialogId, qaIndex }) {
    try {

      const response = await fetch(DELETE_DIALOG_Meg, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({
          dialogId,
          qaIndex,
        })
      });

      const result = await response.json();
      if (result.msg === 'success') {
        // 从当前对话中移除该问答，使用正确的qaIndex
        const newList = state.currentChat.question_list.filter(qa => qa.qa_index !== qaIndex);

        commit('updateCurrentChat', {
          ...state.currentChat,
          question_list: newList
        });
        return { success: true };
      }
    } catch (error) {
      console.error('删除问答失败:', error);
      throw error;
    }
  }
}

// getErrorMessage 函数已被全局错误处理器取代，不再需要

// 添加生成 UUID 的辅助函数
function generateUUID() {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0;
    const v = c === 'x' ? r : (r & 0x3 | 0x8);
    return v.toString(16);
  });
}

export default {
  namespaced: true,
  state,
  mutations,
  actions
}

