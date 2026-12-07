<template>
  <div class="input-area"
       @dragover.prevent="handleDragOver"
       @dragleave.prevent="handleDragLeave"
       @drop.prevent="handleDrop"
       :class="{ 'drag-over': isDragging }">
    <div class="input-wrapper">
      <div class="quick-prompts" v-if="uploadedFiles.length > 0">
        <template v-if="uploadedFiles.length === 1">
          <template v-if="isImageFile(uploadedFiles[0].name)">
            <el-button size="mini" type="info" plain @click="insertPrompt('提取图片中的文字')">提取图片中的文字</el-button>
            <el-button size="mini" type="info" plain @click="insertPrompt('描述这张图')">描述这张图</el-button>
          </template>
          <template v-else-if="isTableFile(uploadedFiles[0].name)">
            <el-button size="mini" type="info" plain @click="insertPrompt('详细分析数据，生成分析报告')">详细分析数据，生成分析报告</el-button>
          </template>
          <template v-else>
            <el-button size="mini" type="info" plain @click="insertPrompt('详细总结这篇文档内容')">详细总结这篇文档内容</el-button>
            <el-button size="mini" type="info" plain @click="insertPrompt('用通俗易懂的话，说说文档讲了什么')">用通俗易懂的话，说说文档讲了什么</el-button>
            <el-button size="mini" type="info" plain @click="insertPrompt('对文档内容进行润色')">对文档内容进行润色</el-button>
          </template>
        </template>
        <template v-else>
          <el-button size="mini" type="info" plain @click="insertPrompt('详细总结这些文档内容')">详细总结这些文档内容</el-button>
          <el-button size="mini" type="info" plain @click="insertPrompt('用通俗易懂的话，说说这些文档讲了什么')">用通俗易懂的话，说说这些文档讲了什么</el-button>
          <el-button size="mini" type="info" plain @click="insertPrompt('生成一个简短的摘要')">生成一个简短的摘要</el-button>
        </template>
      </div>
      <div class="input-container">
        <el-input
            ref="userInput"
            v-model="userInput"
            type="textarea"
            :autosize="{ minRows: 1, maxRows: 10 }"
            :maxlength="5000"
            show-word-limit
            placeholder="可上传文件并发送问题"
            @keyup.enter.native="handleKeyboardSubmit"
            @paste.native="handlePaste"
        />

      </div>
      <!-- 上传的附件进度条-->
      <div class="upload-progress" v-if="uploadStatus.isUploading">
        <div class="file-item">
          <div class="file-icon" :class="getFileIconClass(uploadStatus.fileName)">
            <i :class="getFileIconClass(uploadStatus.fileName)"></i>
            <el-progress
                type="circle"
                :percentage="uploadStatus.progress"
                :width="28"
                :stroke-width="3"
                class="circle-progress">
            </el-progress>
          </div>
          <div class="file-name" :title="formatFileName(uploadStatus.fileName)">
            {{ formatFileName(uploadStatus.fileName) }}
          </div>
          <el-button
              type="text"
              size="mini"
              class="cancel-btn"
              @click="cancelUpload">
            <i class="el-icon-close"></i>
          </el-button>
        </div>
      </div>
      <!-- 上传的附件列表-->
      <div class="uploaded-files" v-if="uploadedFiles.length > 0">
        <div class="files-container">
          <div v-for="(file, index) in uploadedFiles" :key="index" class="file-item">
            <div class="file-icon" :class="getFileIconClass(file.name)">
              <i :class="getFileIconClass(file.name)"></i>
            </div>
            <div class="file-name" :title="formatFileName(file.name)">{{ formatFileName(file.name) }}</div>
            <div class="file-progress-bar" v-if="file.status === 'uploading'">
              <div class="progress-bg">
                <div class="progress-fg" :style="{ width: file.progress + '%' }"></div>
              </div>
              <span class="progress-text">{{ file.progress }}%</span>
            </div>
            <i class="el-icon-close remove-file" @click="removeFile(index)"></i>
          </div>
        </div>
      </div>
      <!-- 输入框工具栏 -->
      <div class="input-tools">
        <div class="right-tools">
          <el-tooltip :content="isGenerating && !localStopAttempt ? '停止生成' : '请输入你的问题'" placement="top">
            <el-button
                class="send-button circle-send-btn"
                :class="{
              'sending': isGenerating && !localStopAttempt,
              'active': !isInputEmpty && !isGenerating
            }"
                :disabled="(isInputEmpty && !isGenerating) || (isGenerating && isStopButtonDisabled)"
                @click="isGenerating && !localStopAttempt ? handleStopGenerating() : handleSubmit()">
              <template v-if="isGenerating && !localStopAttempt">
                <span class="send-dot"></span>
              </template>
              <template v-else>
                <i class="el-icon-top"></i>
              </template>
            </el-button>
          </el-tooltip>
        </div>

        <div class="left-tools">
          <input
              ref="fileInput"
              type="file"
              multiple
              style="display:none"
              @change="handleFileInput"
              accept=".xls,.xlsx,.csv,.pptx,.ppt,.doc,.docx,.txt,.pdf,.md,.jpg,.jpeg,.png"
          />
          <el-tooltip placement="top">
            <div slot="content" style="white-space: pre-line;">
              ·文件数量:最多 10个<br>·文件类型:xls、xlsx、csv、<br>pptx、ppt、<br>doc、docx、txt、pdf、<br>md、jpg、jpeg、png
            </div>
            <el-button type="primary" size="mini" class="upload-btn" plain @click="$refs.fileInput.click()">
              <i class="el-icon-paperclip"></i>
            </el-button>
          </el-tooltip>

          <el-tooltip :content="getThinkingTooltipContent()" placement="top">
            <el-button
                class="thinking-btn"
                size="mini"
                type="info"
                :class="{ active: showReasoning }"
                @click="toggleThinking"
                :disabled="!currentModel">
              <img :src="showReasoning ? require('@/assets/styles/thinking2.png') : require('@/assets/styles/thinking1.png')" alt="" class="thinking-icon">
              <span class="thinking-text">深度思考</span>
            </el-button>
          </el-tooltip>

          <div class="model-selector-wrapper">
            <el-tooltip content="选择模型" placement="top">
              <el-button
                  class="model-select-btn"
                  size="mini"
                  type="info"
                  :disabled="!availableModels.length"
                  @click="toggleModelSelector">
                <i class="el-icon-cpu"></i>
                {{ currentModel || '选择模型' }}
              </el-button>
            </el-tooltip>

            <!-- 模型选择器下拉菜单 -->
            <div class="model-selector-dropdown" v-if="showModelSelector" @click.stop>
              <div class="model-selector">
                <div class="model-options">
                  <div v-for="model in availableModels"
                       :key="model"
                       class="model-option"
                       :class="{ active: currentModel === model }"
                       @click="selectModel(model)">
                    <img src="@/assets/styles/deepseek.png" alt="" class="model-logo">
                    <span>{{ model }}</span>
                    <i v-if="currentModel === model" class="el-icon-check"></i>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <el-button
              class="writing-template-btn"
              size="mini"
              type="info"
              @click.stop.prevent="toggleWritingTemplate">
            <i class="el-icon-document"></i>
            写作模板
          </el-button>
        </div>
      </div>

      <div class="writing-template-container" v-if="showWritingTemplate">
        <writing-template-selector @select-template="handleSelectTemplate" />
      </div>
    </div>
  </div>
</template>

<script>
import WritingTemplateSelector from './WritingTemplateSelector.vue'
import { debounce } from 'lodash'

export default {
  name: 'InputArea',
  components: {
    WritingTemplateSelector
  },
  props: {
    showReasoning: {
      type: Boolean,
      default: false
    },
    docUploadUrl: {
      type: String,
      required: true
    },
    isSubmitting: {
      type: Boolean,
      default: false
    },
    isGenerating: {
      type: Boolean,
      default: false
    },
    currentGeneratingIndex: {
      type: Number,
      default: -1
    },
    currentModel: {
      type: String,
      default: ''
    },
    availableModels: {
      type: Array,
      default: () => []
    }
  },
  data() {
    return {
      userInput: '',
      uploadConfig: {
        maxFileSize: 10 * 1024 * 1024, // 10MB
      },
      uploadStatus: {
        isUploading: false,
        fileName: '',
        progress: 0,
        uploadTimer: null
      },
      uploadedFiles: [],
      isStopButtonDisabled: false,
      localStopAttempt: false,
      showWritingTemplate: false,
      showModelSelector: false,
      isDragging: false,
      scrollLocked: false,
      lastScrollPosition: 0
    }
  },
  computed: {
    isInputEmpty() {
      return !this.userInput.trim() && this.uploadedFiles.length === 0;
    }
  },
  mounted() {
    // 清除缓存并从缓存加载文件信息
    this.clearAndLoadFileCache();

    // 添加页面刷新和关闭事件监听
    window.addEventListener('beforeunload', this.clearFileCache);

    // 添加滚动事件监听
    window.addEventListener('scroll', this.handleScroll, { passive: true });

    // 添加全局点击事件监听，用于关闭模型选择器
    document.addEventListener('click', this.handleClickOutside);

    // 添加防抖的滚动处理
    this.debouncedScrollHandler = debounce(this.handleScroll, 100);

  },
  methods: {
    // 添加格式化文件名的方法，去掉时间戳（下划线前的内容）
    formatFileName(fileName) {
      if (!fileName) return '';
      // 如果文件名包含下划线，只显示下划线后面的部分
      const parts = fileName.split('_');
      if (parts.length > 1) {
        // 检查第一部分是否可能是时间戳（纯数字）
        if (/^\d+$/.test(parts[0])) {
          return parts.slice(1).join('_');
        }
      }
      // 如果没有下划线或第一部分不是时间戳，返回原始文件名
      return fileName;
    },
    handleKeyboardSubmit(e) {
      // 如果按下shift键，不提交而是换行
      if (e.shiftKey) return
      e.preventDefault()

      // 检查是否有内容可提交
      if (this.isInputEmpty) {
        this.$message.warning('请输入问题后再发送');
        return;
      }

      this.handleSubmit()
    },
    handleSubmit() {
      // 检查是否有内容可提交
      if (this.isInputEmpty) {
        this.$message.warning('请输入问题后再发送');
        return;
      }

      if (this.isSubmitting) return;

      // 准备问题文本和附件信息
      const question = this.userInput.trim();
      const attachments = this.uploadedFiles.map(file => ({
        fileName: file.name,
        fileOSSID: file.ossId || '', // 只用 ossId，保证 fileOSSID 字段一定存在
        type: file.type,
        content: file.content || ''
      }));

      // console.log('发送问题:', question);
      // console.log('附件信息:', attachments);

      // 清空输入框和文件列表
      this.userInput = '';

      // 清空已上传的文件列表和缓存
      this.uploadedFiles = [];
      this.clearFileCache();

      // 发送到父组件，包含深度思考状态和推理显示状态
      this.$emit('submit', question, attachments, this.showReasoning);
    },
    handleFileProgress(event, file) {
      // 如果启用真实进度，取整数确保展示友好
      if (event && event.percent) {
        // 将真实进度限制在95%以内，留5%给服务器处理
        this.uploadStatus.progress = Math.min(Math.floor(event.percent), 95);
      }
    },

    handleFileSuccess(res, file) {
      // 调试输出上传响应
      console.log('[handleFileSuccess] 上传响应:', res, '原始文件:', file);
      // console.log('收到上传响应:', res);
      // console.log('上传的文件:', file);

      // 清除定时器
      if (this.uploadStatus.uploadTimer) {
        clearInterval(this.uploadStatus.uploadTimer);
        this.uploadStatus.uploadTimer = null;
      }

      // 设置进度为100%
      this.uploadStatus.progress = 100;

      // 延迟关闭进度条，给用户一个完成的视觉反馈
      setTimeout(() => {
        try {
          // 处理后端返回的数据
          let success = false;
          let fileName = '';
          let fileOSSID = '';
          let content = ''; // 添加content字段存储文档内容

          // 首先检查是否存在错误代码
          if (res.code === 500 || res.code === '500') {
            // 处理后端返回的错误
            const errorMsg = res.message || '文件上传失败：服务器内部错误';
            // console.error('上传失败:', errorMsg);
            this.$message.error(errorMsg);

            // 重置上传状态
            this.uploadStatus.isUploading = false;
            this.uploadStatus.fileName = '';
            this.uploadStatus.progress = 0;
            return;
          }

          // 检查后端返回的数据格式
          if ((res.code === 200 || res.code === '200') && res.fileOSSID) {
            success = true;
            fileName = res.fileName || file.name;
            fileOSSID = res.fileOSSID;
            content = res.content || ''; // 保存文档内容
          } else if (res.code === 0 && res.data) {
            // 兼容之前的格式
            success = true;
            fileName = file.name;
            fileOSSID = res.data.fileOSSID || '';
            content = res.data.content || ''; // 保存文档内容
          }

          // console.log('解析结果:', { success, fileName, fileOSSID, content });

          if (success) {
            // 调试输出 fileOSSID
            console.log('[handleFileSuccess] 解析到 fileOSSID:', fileOSSID);
            if (!fileOSSID) {
              console.warn('[handleFileSuccess] fileOSSID 为空，后端返回内容:', res);
            }
            // 找到对应 uploading 状态的文件并更新其内容，而不是 push 新的
            const idx = this.uploadedFiles.findIndex(f => f.rawFile === file);
            if (idx !== -1) {
              this.$set(this.uploadedFiles, idx, {
                ...this.uploadedFiles[idx],
                name: fileName,
                ossId: fileOSSID, // 保证 ossId 字段一定存在
                content: content, // 保存文档内容
                type: 'file',
                status: 'success',
                progress: 100
              });
              // 调试输出更新后的 uploadedFiles
              console.log('[handleFileSuccess] 更新后的 uploadedFiles:', this.uploadedFiles);
            } else {
              console.warn('[handleFileSuccess] 未找到 uploading 状态的文件，fileName:', file.name);
            }
            // 将文件信息保存到本地存储
            const fileInfo = {
              name: fileName,
              ossId: fileOSSID, // 保证 ossId 字段一定存在
              content: content,
              type: 'file'
            };
            this.saveFileToCache(fileInfo);

            this.$message.success('文件上传成功');
            this.$nextTick(() => {
              if (this.$refs.userInput && this.$refs.userInput.focus) {
                this.$refs.userInput.focus();
              }
            });
          } else {
            const errorMsg = res.message || '文件上传失败，服务器响应格式不正确';
            // console.error('上传失败:', errorMsg);
            this.$message.error(errorMsg);
          }
        } catch (error) {
          // console.error('处理上传响应时出错:', error);
          this.$message.error('处理上传响应时出错: ' + error.message);
        }

        // 重置上传状态
        this.uploadStatus.isUploading = false;
        this.uploadStatus.fileName = '';
        this.uploadStatus.progress = 0;
      }, 500);
    },

    // 保存文件信息到缓存，但添加标记，表示这是临时文件
    saveFileToCache(fileInfo) {
      try {
        if (!fileInfo || !fileInfo.name) return;

        const fileDataToCache = {
          name: fileInfo.name,
          ossId: fileInfo.ossId, // 统一用 ossId
          content: fileInfo.content,
          type: fileInfo.type,
          timestamp: Date.now(), // 添加时间戳
          isTemporary: true // 添加标记表示这是临时文件
        };

        localStorage.setItem('uploadedFile', JSON.stringify(fileDataToCache));
        // console.log('文件信息已保存到缓存:', fileDataToCache);
      } catch (error) {
        // console.error('保存文件信息到缓存失败:', error);
      }
    },

    // 从缓存加载文件信息
    loadFileFromCache() {
      try {
        // 该方法被禁用，不再从缓存加载文件
        // console.log('文件从缓存加载已禁用，确保页面刷新时不会保留文件信息');
        // 确保缓存被清除
        localStorage.removeItem('uploadedFile');
        return;

        /*
        const cachedFile = localStorage.getItem('uploadedFile');
        if (cachedFile) {
          const fileInfo = JSON.parse(cachedFile);

          // 确保有必要的文件信息字段
          if (fileInfo && fileInfo.name && (fileInfo.ossId || fileInfo.content)) {
            // 确保不重复添加
            if (this.uploadedFiles.length === 0) {
              // 确保有正确的文件类型
              if (!fileInfo.type) {
                fileInfo.type = 'file';
              }

              this.uploadedFiles.push(fileInfo);
              console.log('已从缓存中加载文件信息:', fileInfo);
            }
          } else {
            console.warn('缓存中的文件信息不完整，忽略:', fileInfo);
            localStorage.removeItem('uploadedFile');
          }
        }
        */
      } catch (error) {
        // console.error('从缓存加载文件信息失败:', error);
        // 出错时清除可能损坏的缓存
        localStorage.removeItem('uploadedFile');
      }
    },

    removeFile(index) {
      // console.log('移除文件，索引:', index, '文件:', this.uploadedFiles[index]);

      // 删除文件时，只从缓存和列表中移除，不影响正在进行的流式生成
      this.uploadedFiles.splice(index, 1);

      // 如果移除后文件列表为空，清除缓存
      if (this.uploadedFiles.length === 0) {
        this.clearFileCache();
      }
    },

    // 添加处理上传错误的方法
    handleFileError(err, file) {
      // console.error('文件上传失败:', err);

      // 尝试获取详细错误信息
      let errorMessage = '文件上传失败，请检查网络连接或稍后重试';

      try {
        // 尝试解析错误响应
        if (err.response) {
          // 服务器返回了错误状态码
          // console.error('服务器响应:', err.response);
          // 尝试解析JSON格式的响应
          if (err.response.data) {
            let errorData = err.response.data;

            // 处理字符串格式的响应
            if (typeof errorData === 'string' && errorData.trim().startsWith('{')) {
              try {
                errorData = JSON.parse(errorData);
              } catch (e) {
                // console.error('JSON解析失败:', e);
              }
            }

            // 处理不同格式的错误响应
            if (errorData.message) {
              errorMessage = `上传失败: ${errorData.message}`;
            } else if (errorData.code === 500 || errorData.code === '500') {
              // 处理后端返回的 code=500 格式
              errorMessage = errorData.message || '文件上传失败: 服务器内部错误';
            } else {
              errorMessage = `上传失败: 服务器错误 (${err.response.status})`;
            }
          } else {
            errorMessage = `上传失败: 服务器错误 (${err.response.status})`;
          }
        } else if (err.request) {
          // 请求发送了但没有收到响应
          // console.error('没有收到服务器响应');
          errorMessage = '上传失败: 服务器没有响应，请检查后端服务是否正常';
        } else {
          // 请求配置出错
          // console.error('请求配置错误:', err.message);
          errorMessage = `上传失败: ${err.message}`;
        }
      } catch (parseError) {
        // console.error('解析错误响应时出错:', parseError);
        errorMessage = '文件上传失败，服务器无法解析';
        this.$message.error(errorMessage);
      }

      // 清除定时器，避免多个定时器同时运行
      if (this.uploadStatus.uploadTimer) {
        clearInterval(this.uploadStatus.uploadTimer);
        this.uploadStatus.uploadTimer = null;
      }

      // 提示用户
      this.$message.error(errorMessage);

      // 重置上传状态
      this.uploadStatus.isUploading = false;
      this.uploadStatus.fileName = '';
      this.uploadStatus.progress = 0;

      // 检查是否为跨域错误
      if (err.message && err.message.includes('NetworkError') ||
          (err.response && err.response.status === 0)) {
        // console.error('可能是跨域问题，请检查后端CORS配置');
        this.$message.warning('检测到可能的跨域问题，请确认后端已启用CORS');
      }

      // 打印上传配置信息
      // console.log('文件上传URL:', this.docUploadUrl);
      // console.log('文件信息:', file);
    },
    handleStopGenerating() {
      console.log('[InputArea] 当前生成状态:', this.isGenerating);
      // 立即设置本地停止尝试状态
      this.localStopAttempt = true;
      // 禁用按钮以防止重复点击
      this.isStopButtonDisabled = true;
      // 如果按钮显示为停止状态，但找不到有效的生成索引，则尝试强制停止所有可能的活动流
      if (this.isGenerating && this.currentGeneratingIndex === -1) {
        // console.warn('[InputArea] 存在不一致状态：按钮显示为停止但找不到活动索引')
        this.$emit('stop-generating', -999); // 特殊标记，表示需要查找任何可能的活动流

        setTimeout(() => {
          // 1秒后重置按钮状态，但保持本地停止尝试标记
          this.isStopButtonDisabled = false;

          // 3秒后如果仍在生成，允许再次点击停止
          setTimeout(() => {
            this.localStopAttempt = false;
          }, 2000);
        }, 1000);

        return;
      }

      // 检查索引有效性
      if (this.currentGeneratingIndex !== -1) {
        // console.log('[InputArea] Emitting stop-generating with index:', this.currentGeneratingIndex);
        this.$emit('stop-generating', this.currentGeneratingIndex);

        // 延迟重置按钮状态，给用户更明确的反馈
        setTimeout(() => {
          // 1秒后重置按钮禁用状态
          this.isStopButtonDisabled = false;

          // 3秒后如果仍在生成，允许再次点击停止
          setTimeout(() => {
            this.localStopAttempt = false;
          }, 2000);
        }, 1000);
      } else {
        // console.warn('[InputArea] Cannot stop generating: currentGeneratingIndex is -1');

        // 即使没有有效索引，也延迟重置按钮状态
        setTimeout(() => {
          this.isStopButtonDisabled = false;
          this.localStopAttempt = false;
        }, 1000);
      }
    },
    // 清除文件缓存
    clearFileCache() {
      // console.log('InputArea: 清除文件缓存');
      localStorage.removeItem('uploadedFile');
      this.uploadedFiles = [];
    },

    // 清除并加载文件缓存
    clearAndLoadFileCache() {
      // 强制先清除文件缓存，确保页面刷新时不会保留文件信息
      this.clearFileCache();
    },
    percentFormat(percentage) {
      return `${Math.floor(percentage)}%`;
    },
    cancelUpload() {
      // 实现取消上传的逻辑
      // console.log('取消上传');

      // 清除定时器
      if (this.uploadStatus.uploadTimer) {
        clearInterval(this.uploadStatus.uploadTimer);
        this.uploadStatus.uploadTimer = null;
      }

      // 重置状态
      this.uploadStatus.isUploading = false;
      this.uploadStatus.fileName = '';
      this.uploadStatus.progress = 0;

      // 提示用户
      this.$message.info('已取消文件上传');
    },
    getFileIconClass(fileName) {
      const fileExt = fileName.substring(fileName.lastIndexOf('.') + 1).toLowerCase();

      // 返回适合的Element UI图标
      switch (fileExt) {
        case 'xls':
        case 'xlsx':
        case 'csv':
          return 'el-icon-tickets excel-icon';
        case 'pptx':
        case 'ppt':
        case 'pps':
          return 'el-icon-data-line ppt-icon';
        case 'doc':
        case 'docx':
        case 'txt':
        case 'wps':
          return 'el-icon-document word-icon';
        case 'pdf':
          return 'el-icon-document pdf-icon';
        case 'md':
        case 'json':
          return 'el-icon-notebook-2 code-icon';
        case 'jpg':
        case 'png':
          return 'el-icon-picture-outline image-icon';
        default:
          return 'el-icon-question unknown-icon';
      }
    },
    toggleWritingTemplate() {
      // 实现切换写作模板的逻辑
      // console.log('切换写作模板');
      this.showWritingTemplate = !this.showWritingTemplate;
      // 关闭模型选择器
      this.showModelSelector = false;
    },
    getThinkingTooltipContent() {
      return this.showReasoning ? '点击关闭深度思考' : '点击开启深度思考';
    },
    toggleThinking() {
      this.$emit('toggle-thinking-mode');
    },
    toggleModelSelector() {
      // 切换模型选择器显示状态
      this.showModelSelector = !this.showModelSelector;
      // 关闭写作模板
      this.showWritingTemplate = false;
    },
    closeModelSelector() {
      this.showModelSelector = false;
    },
    handleClickOutside(event) {
      // 检查点击是否在模型选择器外部
      const modelSelectorWrapper = this.$el.querySelector('.model-selector-wrapper');
      if (modelSelectorWrapper && !modelSelectorWrapper.contains(event.target)) {
        this.showModelSelector = false;
      }
    },
    selectModel(model) {
      // 选择模型
      this.$emit('select-model', model);
      this.showModelSelector = false;
      this.$message.success(`已切换到 ${model} 模型`);
    },
    handleSelectTemplate(templateKey) {
      // 实现选择模板后的逻辑
      // console.log('选择模板 key:', templateKey);
      const templateText = this.getTemplateText(templateKey);
      this.userInput = templateText;
      this.showWritingTemplate = false;
    },
    getTemplateText(templateType) {
      // 根据模板类型返回不同的模板文本
      const templates = {
        // 工作栏模板
        '话术': '我是一名[输入职业]，帮我写一段面向[输入对象]的话术内容，不要太长，用于[使用场景]。',
        '研究报告': '我的职业是[输入职业]，帮我写一篇关于[主题]的研究报告。',
        '总结汇报': '我的职业是[输入职业]，帮我写一份关于[例如：项目进展总结、团队工作成果或其他]的总结汇报，需要包含[项目进展总结]、[工作内容与成果]和[成果]。',
        '心得体会': '我的职业是[输入职业]，帮我写一份关于[主题]的心得体会。',
        '思想汇报': '我的职业是[输入职业]，帮我写一份关于[主题]的思想汇报。',
        '方案策划': '我是一名[输入职业，例如职业策划人]，帮我写一个[方案类型：如线下读书会活动方案等]的方案，需要包含但不限于策划目标、详细计划、所需资源和预算、效果评估、风险应对等。',
        '演讲稿': '我是一名[输入职业]，帮我写一篇演讲稿，主题是关于[主题]，字数为[输入数字]左右。',
        '申请': '帮我写一个交给[输入对象] 关于[主题：例如出差]的申请，理由是[一句话简述原因]。',
        '邮件': '帮我写一封发给[输入对象]客户 的邮件，内容是[一句话简述内容要求]。',
        '会议纪要': '帮我写一个讨论[主题]会议纪要，语气需要正式的，需要包含本周会议的主要讨论内容、核心结论以及后续计划，字数在 [输入数字]字左右。',
        '日报': '我的职业是[输入职业]，帮我写一份今天的日报，包含[工作内容与成果]和[后续计划]。',
        '周报': '我的职业是[输入职业]，帮我写一份本周的周报总结，包含[工作内容与成果]和[后续计划]。',
        '月报': '我的职业是[输入职业]，帮我写一份本月的月报总结，包含[工作内容与成果]、[反思]和[后续计划]。',
        '大纲': '帮我生成一个关于[主题]的大纲，用于[使用场景，例如PowerPoint]制作。',
        '头脑风暴': '我是一名[输入职业]产品经理 ，帮我就[主题]进行头脑风暴，不少于[输入数字]10个点子，每个创新想法都不能和其他重复，需要有明显的差异性。',

        // 商业营销栏模板
        '宣传文案': '我是一名[输入职业，例如客户经理]，帮我就[主题]进行头脑风暴，不少于[输入数字]个点子，每个创新想法都不能和其他重复，需要有明显的差异性。',
        '市场调研报告': '我是一名[输入职业 例如：营销专家]，帮我写一个关于[主题]的市场调研报告，需要包含调研背景、调研目标、调研方法、市场分析、总结建议等，以总分总结构呈现。',
        '广告创意文案': '帮我给[产品]写[输入个数]个广告创意文案，文案风格为[年轻人喜欢的幽默的]，要求每个广告创意文案的字数控制在[输入数字]左右，每个创意文案不重复，有明显的差异。',
        '推广策略': '帮我给[产品]写一篇推广策略，需要包含目标受众分析、推广渠道、传播策略、制定预算、效果评估方案等。',

        // 学习/教育栏模板
        '论文': '我的研究领域是[输入研究领域]，帮我写一篇关于[主题]的论文。',
        '教案': '帮我写一份教案，授课对象是[年龄学段]，主题是[课程名称]。',

        // 社媒文章栏模板
        '文章': '我是一个[输入职业，例如：银行自媒体人]，帮我写一篇关于[主题]的[平台：如公众号、知乎、头条等]文章，需要符合该平台写作风格。',
        '小红书': '帮我生成一篇关于[主题]的小红书文案。文案需要包含标题和正文。标题需根据主题改编为小红书风格，适当使用emoji来增强视觉吸引力和情感表达。',
        '朋友圈': '帮我生成一条关于[主题]的朋友圈。',
        '微博': '我想对[主题]发一条微博，帮我写一个微博文案。',
        '故事': '帮我写一个关于[主题]的故事。确保故事引人入胜，情节丰富，字数在[输入数字]字左右。',
        '评语': '帮我写一个发布在[平台]上对[输入评语类型：如某理财产品]的好评，字数不少于[输入数字]字。',

        // 文学艺术栏模板
        '诗歌': '帮我写一首关于[主题]的诗歌，格式是[输入古诗词或者现代诗的格式]。',

        // 回复与改写栏模板
        '回复评论': '帮我以[店主]的身份回复回复下面提供的"评论"内容，需要对评论中提到的问题作出正向回复，回复态度亲和，用语礼貌:[这里输入消息内容]',
        '回复消息': '帮我以[输入职业]身份回复下面提供的"消息"内容：[这里输入消息内容]',
        '回复邮件': '帮我以[输入职业]身份回复下面提供的"邮件"内容，我要在邮件中告知对方[一句话简述内容要求]：[这里输入邮件内容]',
        '润色': '帮我对以下内容进行润色，润色要求[输入要求，例如语言风格幽默]，润色字数限制为[输入数字]：[这里输入要优化的内容]。',
        '校对': '帮我对以下内容进行校对并修正：[这里输入要优化的内容]',
        '调整语气': '帮我将以下内容的语气调整为正式的：[这里输入要优化的内容]'
      };

      return templates[templateType] || '请在此输入您的内容...';
    },
    // 判断是否为图片文件
    isImageFile(fileName) {
      const imageExts = ['jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'];
      const ext = fileName.split('.').pop().toLowerCase();
      return imageExts.includes(ext);
    },

    // 判断是否为表格文件
    isTableFile(fileName) {
      const tableExts = ['xls', 'xlsx', 'csv'];
      const ext = fileName.split('.').pop().toLowerCase();
      return tableExts.includes(ext);
    },

    // 插入提示文本到输入框
    insertPrompt(prompt) {
      // 如果输入框已有内容，添加换行符
      if (this.userInput.trim()) {
        this.userInput += '\n' + prompt;
      } else {
        this.userInput = prompt;
      }
    },
    // 处理拖拽悬停
    handleDragOver(e) {
      e.preventDefault();
      this.isDragging = true;
    },

    // 处理拖拽离开
    handleDragLeave(e) {
      e.preventDefault();
      this.isDragging = false;
    },

    // 处理文件拖放
    handleDrop(e) {
      e.preventDefault();
      this.isDragging = false;

      const files = Array.from(e.dataTransfer.files);
      if (files.length > 0) {
        this.handleFiles(files);
      }
    },

    // 处理粘贴事件
    handlePaste(e) {
      // console.log('Paste event triggered');
      const items = e.clipboardData?.items;
      if (!items) {
        // console.log('No clipboard items found');
        return;
      }

      const files = [];
      for (let i = 0; i < items.length; i++) {
        const item = items[i];
        // console.log('Clipboard item:', item.type, item.kind);

        if (item.kind === 'file') {
          const file = item.getAsFile();
          if (file) {
            // console.log('Found file:', file.name, file.type);
            files.push(file);
          }
        }
      }

      if (files.length > 0) {
        // console.log('Processing pasted files:', files);
        e.preventDefault(); // 阻止默认粘贴行为
        this.handleFiles(files);
      }
    },

    // 处理文件上传
    handleFiles(files) {
      // 检查文件数量限制
      if (this.uploadedFiles.length + files.length > 5) {
        this.$message.warning('最多只能上传5个文件，请先删除已有文件');
        return;
      }

      // 处理每个文件
      files.forEach(file => {
        // 先在uploadedFiles里加一条记录
        const fileInfo = {
          name: file.name,
          progress: 0,
          status: 'uploading', // uploading | success | error
          rawFile: file // 保留原始file对象，便于后续处理
        };
        this.uploadedFiles.push(fileInfo);

        const formData = new FormData();
        formData.append('file', file);

        const xhr = new XMLHttpRequest();
        xhr.open('POST', this.docUploadUrl, true);
        xhr.setRequestHeader('Accept', 'application/json');

        xhr.upload.onprogress = (event) => {
          if (event.lengthComputable) {
            // 目标进度（真实进度，最大90）
            const realPercent = Math.round((event.loaded / event.total) * 90);
            // 只允许进度递增
            if (!fileInfo._progressTimer) {
              fileInfo._progressTimer = setInterval(() => {
                if (fileInfo.progress < realPercent) {
                  // 递增到目标进度
                  fileInfo.progress = Math.min(fileInfo.progress + 2, realPercent);
                  this.$forceUpdate();
                } else if (fileInfo.progress >= 90) {
                  clearInterval(fileInfo._progressTimer);
                  fileInfo._progressTimer = null;
                }
              }, 120);
            }
          }
        };

        xhr.onload = () => {
          if (xhr.status >= 200 && xhr.status < 300) {
            const res = JSON.parse(xhr.responseText);
            // 上传完成后，进度条平滑补到100%
            if (fileInfo._progressTimer) {
              clearInterval(fileInfo._progressTimer);
              fileInfo._progressTimer = null;
            }
            const finishTimer = setInterval(() => {
              if (fileInfo.progress < 100) {
                fileInfo.progress = Math.min(fileInfo.progress + 5, 100);
                this.$forceUpdate();
              } else {
                clearInterval(finishTimer);
              }
            }, 80);
            fileInfo.status = 'success';
            this.handleFileSuccess(res, file);
          } else {
            fileInfo.status = 'error';
            this.handleFileError(xhr, file);
          }
          this.$forceUpdate();
        };

        xhr.onerror = () => {
          if (fileInfo._progressTimer) {
            clearInterval(fileInfo._progressTimer);
            fileInfo._progressTimer = null;
          }
          fileInfo.status = 'error';
          this.handleFileError(xhr, file);
          this.$forceUpdate();
        };

        xhr.send(formData);
      });
    },
    handleFileInput(e) {
      const files = Array.from(e.target.files);
      // 校验数量
      if (files.length + this.uploadedFiles.length > 5) {
        this.$message.warning('最多只能上传5个文件，请先删除已有文件');
        e.target.value = '';
        return;
      }
      // 校验类型和大小
      const supportedTypes = [
        'xls', 'xlsx', 'csv',
        'pptx', 'ppt',
        'doc', 'docx', 'txt', 'pdf',
        'md',
        'jpg', 'jpeg', 'png'
      ];
      for (let f of files) {
        const ext = f.name.split('.').pop().toLowerCase();
        if (!supportedTypes.includes(ext)) {
          this.$message.error(`不支持的文件类型: ${ext}，请上传 ${supportedTypes.join(', ')} 格式的文件`);
          e.target.value = '';
          return;
        }
        if (f.size > this.uploadConfig.maxFileSize) {
          this.$message.warning(`文件 ${f.name} 大小不能超过10MB`);
          e.target.value = '';
          return;
        }
      }
      // 全部校验通过，手动上传
      files.forEach(file => {
        // 1. 立即push，UI立刻渲染
        const fileInfo = {
          name: file.name,
          progress: 0,
          status: 'uploading',
          rawFile: file
        };
        this.uploadedFiles.push(fileInfo);

        const formData = new FormData();
        formData.append('file', file);

        const xhr = new XMLHttpRequest();
        xhr.open('POST', this.docUploadUrl, true);

        xhr.setRequestHeader('Accept', 'application/json');

        xhr.upload.onprogress = (event) => {
          if (event.lengthComputable) {
            // 目标进度（真实进度，最大90）
            const realPercent = Math.round((event.loaded / event.total) * 90);
            // 只允许进度递增
            if (!fileInfo._progressTimer) {
              fileInfo._progressTimer = setInterval(() => {
                if (fileInfo.progress < realPercent) {
                  // 递增到目标进度
                  fileInfo.progress = Math.min(fileInfo.progress + 5, realPercent);
                  this.$forceUpdate();
                } else if (fileInfo.progress >= 90) {
                  clearInterval(fileInfo._progressTimer);
                  fileInfo._progressTimer = null;
                }
              }, 60);
            }
          }
        };

        xhr.onload = () => {
          if (xhr.status >= 200 && xhr.status < 300) {
            const res = JSON.parse(xhr.responseText);
            // 上传完成后，进度条平滑补到100%
            if (fileInfo._progressTimer) {
              clearInterval(fileInfo._progressTimer);
              fileInfo._progressTimer = null;
            }
            const finishTimer = setInterval(() => {
              if (fileInfo.progress < 100) {
                fileInfo.progress = Math.min(fileInfo.progress + 10, 100);
                this.$forceUpdate();
              } else {
                clearInterval(finishTimer);
              }
            }, 40);
            fileInfo.status = 'success';
            this.handleFileSuccess(res, file);
          } else {
            fileInfo.status = 'error';
            this.handleFileError(xhr, file);
          }
          this.$forceUpdate();
        };

        xhr.onerror = () => {
          if (fileInfo._progressTimer) {
            clearInterval(fileInfo._progressTimer);
            fileInfo._progressTimer = null;
          }
          fileInfo.status = 'error';
          this.handleFileError(xhr, file);
          this.$forceUpdate();
        };

        xhr.send(formData);
      });
      e.target.value = '';
    },
    // 添加滚动处理方法
    handleScroll() {
      if (this.isGenerating && !this.scrollLocked) {
        // 在生成内容时，记录滚动位置
        this.lastScrollPosition = window.scrollY;
        // 锁定滚动
        this.scrollLocked = true;

        // 使用 requestAnimationFrame 来平滑滚动
        requestAnimationFrame(() => {
          window.scrollTo({
            top: this.lastScrollPosition,
            behavior: 'instant' // 使用 instant 而不是 smooth 来避免动画
          });
          this.scrollLocked = false;
        });
      }
    },
  },
  beforeDestroy() {
    // 组件销毁前清除定时器
    if (this.uploadStatus.uploadTimer) {
      clearInterval(this.uploadStatus.uploadTimer)
      this.uploadStatus.uploadTimer = null
    }
    // 移除事件监听器
    window.removeEventListener('beforeunload', this.clearFileCache);
    window.removeEventListener('scroll', this.handleScroll);
    document.removeEventListener('click', this.handleClickOutside);
  }
}
</script>

<style lang="scss" scoped>
.input-area {
  margin-bottom: 50px;
  background: #fff;
  border: 1px solid #e9ecef;
  border-radius: 15px;
  display: flex;
  gap: 12px;
  align-items: flex-start;
  position: relative;
  overflow-anchor: none;
  overscroll-behavior: contain;
  -webkit-overflow-scrolling: touch;
  will-change: transform;
  transform: translateZ(0);
  backface-visibility: hidden;
  perspective: 1000;
  transform-style: preserve-3d;

  /* Center horizontally and set width to 70% */
  width: 65%;
  margin-left: auto;
  margin-right: auto;
  // margin-bottom: 5%;

  &.drag-over {
    background-color: rgba(64, 158, 255, 0.1);
    border: 2px dashed #409EFF;
  }

  .drag-overlay {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: rgba(255, 255, 255, 0.9);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    z-index: 1000;
    border: 2px dashed #409EFF;
    border-radius: 8px;

    i {
      font-size: 48px;
      color: #409EFF;
      margin-bottom: 16px;
    }

    span {
      font-size: 18px;
      color: #409EFF;
    }
  }

  .input-wrapper {
    flex: 1;
    position: relative;
    margin-top: 10px;
    overflow-anchor: none;
    overscroll-behavior: contain;
    -webkit-overflow-scrolling: touch;
    will-change: transform;
    transform: translateZ(0);
    backface-visibility: hidden;
    perspective: 1000;
    transform-style: preserve-3d;
    width: 100%; /* Ensure full width inside the centered area */

    .file-indicator {
      position: absolute;
      top: -22px;
      left: 0px;
      z-index: 2;
      display: flex;
      align-items: center;
      gap: 4px;
      font-size: 12px;
      color: var(--text-secondary);
      background-color: rgba(245, 245, 245, 0.8);
      padding: 2px 6px;
      border-radius: 4px;
      box-shadow: 0 1px 2px rgba(0, 0, 0, 0.05);

      i {
        font-size: 14px;
        color: #409EFF;
      }
    }

    .input-container {
      padding-bottom: 5px;
      position: relative;
      width: 100%;
      overflow-anchor: none;
      overscroll-behavior: contain;
      -webkit-overflow-scrolling: touch;
      will-change: transform;
      transform: translateZ(0);
      backface-visibility: hidden;
      perspective: 1000;
      transform-style: preserve-3d;

      .el-textarea {
        width: 100%;

        :deep(.el-textarea__inner) {
          padding-left: 16px;
          padding-top: 10px;
          padding-bottom: 64px;
          // padding-right: 64px;
          // background-color: var(--bg-secondary);
          border-color: #fff;
          // color: var(--text-primary);
          // border-radius: 15px; /* 设置输入框四角弯曲弧度 */
          max-height:250px;
          overflow-y: auto;
          overflow-anchor: none;
          overscroll-behavior: contain;
          -webkit-overflow-scrolling: touch;
          will-change: transform;
          transform: translateZ(0);
          backface-visibility: hidden;
          perspective: 1000;
          transform-style: preserve-3d;
          font-family: "Microsoft YaHei", "微软雅黑", sans-serif; /* 添加微软雅黑字体 */
          font-size: 15px; /* 保持字体大小 */
          letter-spacing: 0.8px; /* 增加字符间距 */
          resize: none;
          &::-webkit-resizer { display: none; }

          &::placeholder {
            color: var(--text-tertiary);
          }
        }

        :deep(.el-input__count) {
          bottom: 10px;
          right: 10px;
          color: #d4d8df;
          font-size: 12px;
        }
      }
    }

    .send-button {
      position: absolute;
      right: 12px;
      bottom: 2px;
      z-index: 10;
      padding: 8px 16px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 14px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      border-radius: 4px;
      height: 36px;
      transition: all 0.3s;

      i {
        margin-right: 4px;
      }

      &:hover {
        background-color: #66b1ff;
      }

      &:active {
        background-color: #3a8ee6;
      }

      &.is-disabled {
        color: #c0c4cc;
        background-color: #edf2fc;
        border-color: #dcdfe6;
        cursor: not-allowed;
        // opacity: 0.7;
        box-shadow: none;
      }

      &.el-button--danger {
        background-color: #f56c6c;
        border-color: #f56c6c;

        &:hover {
          background-color: #f78989;
          border-color: #f78989;
        }

        &:active {
          background-color: #dd6161;
          border-color: #dd6161;
        }
      }
    }

    .upload-progress {
      position: absolute;
      top: -5px;
      left: 10px;
      right: 10px;
      background-color: rgba(255, 255, 255, 0.95);
      border-radius: 8px;
      padding: 8px;
      z-index: 3;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
      transform: translateY(-100%);
      margin-bottom: 5px;

      .file-item {
        display: flex;
        flex-direction: column;
        align-items: center;
        max-width: 100px;
        position: relative;

        .file-icon {
          margin-bottom: 6px;
          width: 36px;
          height: 36px;
          line-height: 36px;
          text-align: center;
          border-radius: 4px;
          background-color: #f0f7ff;
          position: relative;

          i {
            font-size: 20px;
            color: #409EFF;

            &.excel-icon {
              color: #1D6F42; // Excel绿色
            }

            &.word-icon {
              color: #185ABD; // Word蓝色
            }

            &.ppt-icon {
              color: #D24726; // PPT橙色
            }

            &.pdf-icon {
              color: #F40F02; // PDF红色
            }

            &.code-icon {
              color: #6C3483; // 紫色
            }

            &.image-icon {
              color: #3498DB; // 图片蓝色
            }

            &.unknown-icon {
              color: #95A5A6; // 灰色
            }
          }

          .circle-progress {
            position: absolute;
            bottom: -5px;
            left: -5px;
            z-index: 4;
            transform: scale(0.8);
          }
        }

        .file-name {
          font-size: 12px;
          color: #333;
          font-weight: 500;
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
          width: 100%;
          text-align: center;
        }

        .cancel-btn {
          position: absolute;
          top: 0;
          right: 0;
          padding: 2px;
          font-size: 16px;
          color: #F56C6C;

          &:hover {
            opacity: 0.8;
          }
        }
      }
    }

    .uploaded-files {
      position: absolute;
      top: -140px;  // 调整位置到按钮上方
      left: 10px;
      right: 10px;
      z-index: 2;
      max-height: 150px;
      overflow-y: auto;
      margin-bottom: 5px;
      // background-color: rgba(255, 255, 255, 0.95);
      border-radius: 8px;
      padding: 8px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);

      .files-container {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
      }

      .file-item {
        background-color: #f8f9fa;
        border: 1px solid #e9ecef;
        border-radius: 8px;
        padding: 8px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        display: flex;
        flex-direction: column;
        align-items: center;
        min-width: 70px;
        max-width: 100px;
        position: relative;

        .file-icon {
          margin-bottom: 6px;
          width: 36px;
          height: 36px;
          line-height: 36px;
          text-align: center;
          border-radius: 4px;
          background-color: #f0f7ff;

          i {
            font-size: 20px;
            color: #409EFF;

            &.excel-icon {
              color: #1D6F42; // Excel绿色
            }

            &.word-icon {
              color: #185ABD; // Word蓝色
            }

            &.ppt-icon {
              color: #D24726; // PPT橙色
            }

            &.pdf-icon {
              color: #F40F02; // PDF红色
            }

            &.code-icon {
              color: #6C3483; // 紫色
            }

            &.image-icon {
              color: #3498DB; // 图片蓝色
            }

            &.unknown-icon {
              color: #95A5A6; // 灰色
            }
          }
        }

        .file-name {
          font-size: 12px;
          color: #333;
          font-weight: 500;
          overflow: hidden;
          text-overflow: ellipsis;
          white-space: nowrap;
          width: 100%;
          text-align: center;
        }

        .file-progress-bar {
          width: 100%;
          margin-top: 10px;
          position: relative;
        }
        .progress-bg {
          width: 100%;
          height: 3px;
          background: #f0f0f0;
          border-radius: 3px;
          overflow: hidden;
        }
        .progress-fg {
          height: 100%;
          background: #409EFF;
          transition: width 0.2s;
        }
        .progress-text {
          font-size: 10px;
          color: #888;
          position: absolute;
          right: 0;
          top: -16px;
        }

        .remove-file {
          position: absolute;
          top: 0;
          right: 0;
          font-size: 16px;
          color: #909399;
          cursor: pointer;
          transition: color 0.2s;
          padding: 2px;

          &:hover {
            color: #F56C6C;
          }
        }
      }
    }

    .input-tools {
      margin-bottom: 5px;
      // position: absolute;
      // left: 10px;
      // bottom: 12px;
      // right: 100px;
      // z-index: 2;
      display: flex;
      align-items: center;

      .left-tools {
        display: flex;
        align-items: center;
        gap: 12px;

        .upload-btn {
          padding: 6px 6px;
          display: flex;
          align-items: center;
          gap: 4px;
          background-color: #ffffff !important;
          border: 1px solid #ffffff !important;

          position: fixed;
          right: 50px;

          &:hover {
            background-color: #E0E4ED !important;
            border-color: #E0E4ED !important;
            border-radius: 40% !important;
            transform: translateY(-1px);
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
          }

          &:active {
            transform: translateY(0);
            box-shadow: none;
          }

          i {
            font-size: 20px;
            transform: rotate(134deg);
            font-weight: bold;
            color: #4C4C4C;
          }
        }

        .el-button[type="text"] {
          padding: 4px;

          i {
            font-size: 18px;
            color: var(--text-secondary);
            transition: color 0.3s;
          }

          &:hover i {
            color: var(--active-border);
          }
        }
      }

      .thinking-btn {
        position: relative;
        display: flex;
        align-items: center;
        gap: 4px;
        border-radius: 40px;
        padding: 6px 10px;
        font-size: 12px;
        margin-left: 12px;

        &.el-button--info {
          background-color: #ffffff;
          border-color: #E5EEFF;
          color: #1a2e56;
        }
        //被选中时，按钮颜色变深
        &.active {
          background-color: #C3D8FF;
          border-color: #E5EEFF;
          color: #0057FF;
        }

        &.disabled {
          opacity: 0.7;
          cursor: not-allowed;
        }

        .thinking-icon {
          width: 14px;
          height: 14px;
          margin-right: 2px;
        }

        // 让文字向上移动一点点
        .thinking-text {
          transform: translateY(-2.5px) !important;
          margin-left: 4px;
          display: inline-block;
        }
      }

      .model-selector-wrapper {
        position: relative;
        display: inline-block;
      }

      .model-select-btn {
        display: flex;
        align-items: center;
        gap: 4px;
        border-radius: 40px;
        padding: 6px 10px;
        font-size: 12px;
        margin-left: 12px;

        &.el-button--info {
          background-color: #C3D8FF;
          border-color: #E5EEFF;
          color: #0057FF;
          //opacity: 0.8;
          //
          //&:hover {
          //  opacity: 1;
          //  background-color: #409EFF;
          //}
        }

        i {
          font-size: 14px;
          margin-right: 2px;
        }
      }

      .writing-template-btn {
        display: flex;
        align-items: center;
        gap: 4px;
        border-radius: 6px;
        padding: 6px 10px;
        font-size: 12px;
        margin-left: 12px;

        &.el-button--info {
          background-color: #ffffff;
          border-color: #E5EEFF;
          color: #1a2e56;
          // opacity: 0.7;

          &:hover {
            background-color: #C3D8FF;
            border-color: #E5EEFF;
            color: #0057FF;
          }
        }

        &.el-button--primary {
          opacity: 1;
        }

        i {
          font-size: 14px;
          margin-right: 2px;
        }
      }
    }
  }

  .writing-template-container {
    position: absolute;
    top: -5px;
    left: 0;
    right: 0;
    transform: translateY(-100%);
    z-index: 3;
    margin-bottom: 10px;
    max-height: 400px;
    overflow-y: auto;
  }

  .model-selector-dropdown {
    position: absolute;
    bottom: 100%;
    left: 0;
    z-index: 1000;
    margin-bottom: 8px;
    width: 200px; /* 设置固定宽度 */
    /* 或者使用以下选项之一：
    min-width: 250px; /* 最小宽度 */
    /* width: 100%; /* 与父容器同宽 */

    .model-selector {
      background: #fff;
      border: 1px solid #dcdfe6;
      border-radius: 8px;
      box-shadow: 0 2px 12px rgba(0, 0, 0, 0.1);
      overflow: hidden;

      .model-options {
        max-height: 200px;
        overflow-y: auto;

        .model-option {
          display: flex;
          align-items: center;
          padding: 12px 16px;
          cursor: pointer;
          transition: background-color 0.2s;

          &:hover {
            background-color: #f5f7fa;
          }

          &.active {
            background-color: #e6f7ff;
            color: #409EFF;
          }

          .model-logo {
            width: 20px;
            height: 20px;
            margin-right: 8px;
            border-radius: 4px;
          }

          i {
            margin-left: auto;
            color: #409EFF;
            font-size: 14px;
          }

          span {
            font-size: 14px;
            flex: 1;
          }
        }
      }
    }
  }

  .quick-prompts {
    position: absolute;
    top: -40px;
    left: 0;
    right: 0;
    display: flex;
    gap: 8px;
    padding: 4px 0;
    overflow-x: auto;
    white-space: nowrap;
    z-index: 4;

    .el-button {
      flex-shrink: 0;
      font-size: 12px;
      padding: 6px 12px;
      background-color: #fff;
      border: 1px solid #dcdfe6;
      color: #606266;  // 设置默认文本颜色

      &:hover {
        background-color: #f5f7fa;  // 只改变背景色
        border-color: #c6c8cc;      // 轻微改变边框颜色
        color: #606266;            // 保持文本颜色不变
      }

      &:active {
        background-color: #e6e8eb;  // 点击时的背景色
        border-color: #c6c8cc;
        color: #606266;
      }
    }
  }
}
.send-button.circle-send-btn {
  margin-bottom: 5px;
  width: 30px !important;
  height: 30px !important;
  min-width: 30px !important;
  min-height: 30px !important;
  max-width: 30px !important;
  max-height: 30px !important;
  border-radius: 50% !important;
  padding: 0 !important;
  display: flex !important;
  align-items: center !important;
  justify-content: center !important;
  background: #D6DEE8;
  border: none !important;
  box-shadow: 0 2px 8px rgba(64,158,255,0.08);
  transition: background 0.2s;
  line-height: 1 !important;
  overflow: hidden;
  position: relative;
  .el-button__inner {
    display: flex !important;
    align-items: center !important;
    justify-content: center !important;
    width: 100%;
    height: 100%;
    padding: 0 !important;
  }
  .el-icon-top {
    color: #fff;
    font-size: 22px;
    font-weight: bold;
    display: block;
    margin: 0;
    padding: 0;
    position: absolute;
    left: 47%;
    top: 51%;
    transform: translate(-50%, -50%);
    width: 22px;
    height: 22px;
    line-height: 1;
    text-align: center;
  }
  &:hover {
    background: #337ecc;
  }

  &.active {
    background: #409EFF !important;
    box-shadow: 0 2px 8px rgba(64,158,255,0.2);

    &:hover {
      background: #337ecc !important;
    }
  }
}
.send-button.circle-send-btn.sending {
  background: #4D6BFE;
  .send-dot {
    width: 14px;
    height: 14px;
    background: #fff;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto;
    position: absolute;
    left: 50%;
    top: 50%;
    transform: translate(-50%, -50%);
  }
  .el-icon-top {
    display: none;
  }
  &:hover {
    background: #4D6BFE;
  }
}
</style>

