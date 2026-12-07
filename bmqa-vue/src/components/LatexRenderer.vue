<template>
  <div className="latex-renderer" v-html="renderedContent"></div>
</template>

<script>
import katex from 'katex';
import 'katex/dist/katex.min.css';

export default {
  name: 'LatexRenderer',
  props: {
    content: {
      type: String,
      required: true
    }
  },
  computed: {
    renderedContent() {
      try {
        // 处理行间公式
        let processedContent = this.content;

        // 处理$$...$$格式的块公式
        const blockDoubleDollarRegex = /\$\$([\s\S]*?)\$\$/g;
        processedContent = processedContent.replace(blockDoubleDollarRegex, (match, formula) => {
          try {
            // 清理公式内容：移除多余的空白字符，但保留必要的空格
            const cleanFormula = formula.trim().replace(/\s+/g, ' ');
            return katex.renderToString(cleanFormula, {
              displayMode: true,
              throwOnError: false,
              strict: false
            });
          } catch (error) {
            console.error('Error rendering block formula ($$):', error);
            return match;
          }
        });

        // 处理\[...\]格式的块公式
        const blockRegex = /\\\[([\s\S]*?)\\\]/g;
        processedContent = processedContent.replace(blockRegex, (match, formula) => {
          try {
            return katex.renderToString(formula, {
              displayMode: true,
              throwOnError: false,
              strict: false
            });
          } catch (error) {
            console.error('Error rendering block formula:', error);
            return match;
          }
        });

        // 处理行内公式
        const inlineRegex = /\\\(([\s\S]*?)\\\)/g;
        processedContent = processedContent.replace(inlineRegex, (match, formula) => {
          try {
            return katex.renderToString(formula, {
              displayMode: false,
              throwOnError: false,
              strict: false
            });
          } catch (error) {
            console.error('Error rendering inline formula:', error);
            return match;
          }
        });

        // 处理$...$格式的行内公式
        const inlineDollarRegex = /\$([^$\n]+)\$/g;
        processedContent = processedContent.replace(inlineDollarRegex, (match, formula) => {
          try {
            return katex.renderToString(formula.trim(), {
              displayMode: false,
              throwOnError: false,
              strict: false
            });
          } catch (error) {
            console.error('Error rendering inline formula ($):', error);
            return match;
          }
        });

        return processedContent;
      } catch (error) {
        console.error('Error processing LaTeX content:', error);
        return this.content;
      }
    }
  }
}
</script>

<style scoped>
.latex-renderer {
  line-height: 1.6;
}

.latex-renderer :deep(.katex-display) {
  overflow-x: auto;
  overflow-y: hidden;
}

.latex-renderer :deep(.katex) {
  font-size: 1.1em;
}
</style>

