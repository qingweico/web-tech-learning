<template>
  <div class="writing-template-selector">
    <div class="template-categories">
      <el-tabs v-model="activeCategory" @tab-click="handleCategoryChange">
        <el-tab-pane
            v-for="category in categories"
            :key="category.value"
            :label="category.label"
            :name="category.value">
        </el-tab-pane>
      </el-tabs>
    </div>

    <div class="template-grid">
      <div
          v-for="(template, index) in filteredTemplates"
          :key="index"
          class="template-card"
          @click="selectTemplate(template)">
        <div class="template-icon">
          <i :class="template.icon"></i>
        </div>
        <div class="template-title">{{ template.title }}</div>
        <div class="template-desc">{{ template.description }}</div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'WritingTemplateSelector',
  data() {
    return {
      activeCategory: 'all',
      categories: [
        { label: '全部', value: 'all' },
        { label: '工作', value: 'work' },
        { label: '商业营销', value: 'marketing' },
        { label: '学习/教育', value: 'education' },
        { label: '社交媒体', value: 'social' },
        { label: '文学艺术', value: 'literature' },
        { label: '回复与改写', value: 'reply' }
      ],
      templates: [
        // 工作栏模板
        {
          title: '话术',
          description: '面向特定对象和场景的专业话术内容',
          icon: 'el-icon-chat-line-round',
          categories: ['all', 'work'],
          key: '话术'
        },
        {
          title: '研究报告',
          description: '专业领域的研究报告撰写',
          icon: 'el-icon-notebook-2',
          categories: ['all', 'work'],
          key: '研究报告'
        },
        {
          title: '总结汇报',
          description: '项目进展或团队工作成果的总结',
          icon: 'el-icon-data-analysis',
          categories: ['all', 'work'],
          key: '总结汇报'
        },
        {
          title: '心得体会',
          description: '个人对特定主题的感悟和体会',
          icon: 'el-icon-reading',
          categories: ['all', 'work'],
          key: '心得体会'
        },
        {
          title: '思想汇报',
          description: '个人思想动态和认识提升的汇报',
          icon: 'el-icon-collection',
          categories: ['all', 'work'],
          key: '思想汇报'
        },
        {
          title: '方案策划',
          description: '包含目标、计划、资源、预算的完整方案',
          icon: 'el-icon-suitcase',
          categories: ['all', 'work', 'marketing'],
          key: '方案策划'
        },
        {
          title: '演讲稿',
          description: '用于公开演讲的文字脚本',
          icon: 'el-icon-microphone',
          categories: ['all', 'work', 'literature'],
          key: '演讲稿'
        },
        {
          title: '申请',
          description: '正式场合的申请文书',
          icon: 'el-icon-document-checked',
          categories: ['all', 'work'],
          key: '申请'
        },
        {
          title: '邮件',
          description: '专业场合的邮件沟通',
          icon: 'el-icon-message',
          categories: ['all', 'work'],
          key: '邮件'
        },
        {
          title: '会议纪要',
          description: '会议讨论内容和结论的记录',
          icon: 'el-icon-notebook-1',
          categories: ['all', 'work'],
          key: '会议纪要'
        },
        {
          title: '日报',
          description: '每日工作内容和计划的总结',
          icon: 'el-icon-date',
          categories: ['all', 'work'],
          key: '日报'
        },
        {
          title: '周报',
          description: '每周工作内容和计划的总结',
          icon: 'el-icon-calendar',
          categories: ['all', 'work'],
          key: '周报'
        },
        {
          title: '月报',
          description: '每月工作内容、反思和计划的总结',
          icon: 'el-icon-tickets',
          categories: ['all', 'work'],
          key: '月报'
        },
        {
          title: '大纲',
          description: '用于制作演示文稿的内容框架',
          icon: 'el-icon-menu',
          categories: ['all', 'work', 'marketing', 'education'],
          key: '大纲'
        },
        {
          title: '头脑风暴',
          description: '创新想法的发散性思维',
          icon: 'el-icon-lightning',
          categories: ['all', 'work'],
          key: '头脑风暴'
        },

        // 商业营销栏模板
        {
          title: '宣传文案',
          description: '推广产品或服务的吸引人短文',
          icon: 'el-icon-goods',
          categories: ['all', 'marketing'],
          key: '宣传文案'
        },
        {
          title: '市场调研报告',
          description: '包含调研背景、目标、方法、分析和建议的报告',
          icon: 'el-icon-data-analysis',
          categories: ['all', 'marketing'],
          key: '市场调研报告'
        },
        {
          title: '广告创意文案',
          description: '针对特定产品的创意广告文案',
          icon: 'el-icon-magic-stick',
          categories: ['all', 'marketing'],
          key: '广告创意文案'
        },
        {
          title: '推广策略',
          description: '包含目标受众、渠道、传播策略的完整方案',
          icon: 'el-icon-share',
          categories: ['all', 'marketing'],
          key: '推广策略'
        },

        // 学习/教育栏模板
        {
          title: '论文',
          description: '学术研究领域的专业论文',
          icon: 'el-icon-notebook-2',
          categories: ['all', 'education'],
          key: '论文'
        },
        {
          title: '教案',
          description: '针对特定学段和课程的教学计划',
          icon: 'el-icon-reading',
          categories: ['all', 'education'],
          key: '教案'
        },

        // 社媒文章栏模板
        {
          title: '文章',
          description: '符合各平台写作风格的专业文章',
          icon: 'el-icon-document',
          categories: ['all', 'social'],
          key: '文章'
        },
        {
          title: '小红书',
          description: '带有吸引人标题和正文的小红书文案',
          icon: 'el-icon-picture',
          categories: ['all', 'social'],
          key: '小红书'
        },
        {
          title: '朋友圈',
          description: '适合朋友圈分享的短文本',
          icon: 'el-icon-chat-dot-square',
          categories: ['all', 'social'],
          key: '朋友圈'
        },
        {
          title: '微博',
          description: '适合微博平台的短文本',
          icon: 'el-icon-chat-line-round',
          categories: ['all', 'social'],
          key: '微博'
        },
        {
          title: '故事',
          description: '引人入胜的故事情节',
          icon: 'el-icon-collection',
          categories: ['all', 'social', 'literature'],
          key: '故事'
        },
        {
          title: '评语',
          description: '针对特定平台和产品的评价',
          icon: 'el-icon-chat-dot-round',
          categories: ['all', 'social'],
          key: '评语'
        },

        // 文学艺术栏模板
        {
          title: '诗歌',
          description: '古诗词或现代诗格式的诗歌创作',
          icon: 'el-icon-notebook-1',
          categories: ['all', 'literature'],
          key: '诗歌'
        },

        // 回复与改写栏模板
        {
          title: '回复评论',
          description: '以特定身份回复评论内容',
          icon: 'el-icon-chat-dot-round',
          categories: ['all', 'reply'],
          key: '回复评论'
        },
        {
          title: '回复消息',
          description: '以特定身份回复消息内容',
          icon: 'el-icon-message',
          categories: ['all', 'reply'],
          key: '回复消息'
        },
        {
          title: '回复邮件',
          description: '以特定身份回复邮件内容',
          icon: 'el-icon-document',
          categories: ['all', 'reply'],
          key: '回复邮件'
        },
        {
          title: '润色',
          description: '根据要求对内容进行润色',
          icon: 'el-icon-magic-stick',
          categories: ['all', 'reply'],
          key: '润色'
        },
        {
          title: '校对',
          description: '对内容进行校对和修正',
          icon: 'el-icon-check',
          categories: ['all', 'reply'],
          key: '校对'
        },
        {
          title: '调整语气',
          description: '调整内容的语气风格',
          icon: 'el-icon-edit',
          categories: ['all', 'reply'],
          key: '调整语气'
        }
      ]
    }
  },
  computed: {
    filteredTemplates() {
      if (this.activeCategory === 'all') {
        return this.templates;
      }
      return this.templates.filter(template =>
          template.categories.includes(this.activeCategory)
      );
    }
  },
  methods: {
    handleCategoryChange(tab) {
      console.log('切换到分类:', tab.name);
    },
    selectTemplate(template) {
      console.log('选择模板:', template.title, 'key:', template.key);
      this.$emit('select-template', template.key);
    }
  }
}
</script>

<style lang="scss" scoped>
.writing-template-selector {
  background-color: #fff;
  border-radius: 8px;
  box-shadow: 0 2px 12px 0 rgba(0, 0, 0, 0.1);
  padding: 16px;
  width: 100%;

  .template-categories {
    margin-bottom: 16px;

    :deep(.el-tabs__header) {
      margin-bottom: 20px;
    }

    :deep(.el-tabs__item) {
      font-size: 14px;
      height: 40px;
      line-height: 40px;
    }

    :deep(.el-tabs__active-bar) {
      background-color: #409EFF;
    }
  }

  .template-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
    gap: 16px;

    .template-card {
      background-color: #f9f9f9;
      border-radius: 6px;
      padding: 16px;
      display: flex;
      flex-direction: column;
      align-items: center;
      text-align: center;
      cursor: pointer;
      transition: all 0.3s;
      height: 160px;

      &:hover {
        background-color: #f0f7ff;
        transform: translateY(-3px);
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
      }

      .template-icon {
        font-size: 32px;
        color: #409EFF;
        margin-bottom: 12px;
      }

      .template-title {
        font-size: 16px;
        font-weight: 500;
        margin-bottom: 8px;
        color: #303133;
      }

      .template-desc {
        font-size: 12px;
        color: #909399;
        line-height: 1.4;
        display: -webkit-box;
        -webkit-box-orient: vertical;
        -webkit-line-clamp: 2;
        overflow: hidden;
      }
    }
  }
}
</style>

