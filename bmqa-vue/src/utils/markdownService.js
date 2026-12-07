import MarkdownIt from 'markdown-it'
import hljs from 'highlight.js'
// import 'highlight.js/styles/github.css'  // 注释掉默认样式，避免影响代码块高度
import markdownItKatex from 'markdown-it-katex'
import 'katex/dist/katex.min.css'
import markdownItTaskLists from 'markdown-it-task-lists'
import katex from 'katex'

// 全局悬浮提示功能
window.showCopyToast = function(message, duration = 1500) {
  // 移除可能已存在的提示
  const existingToasts = document.querySelectorAll('.copy-toast');
  existingToasts.forEach(toast => {
    if (document.body.contains(toast)) {
      document.body.removeChild(toast);
    }
  });

  // 创建提示元素
  const toast = document.createElement('div');
  toast.className = 'copy-toast';
  toast.textContent = message || '已复制到剪贴板';
  toast.style.position = 'fixed';
  toast.style.bottom = '60px';
  toast.style.left = '50%';
  toast.style.transform = 'translateX(-50%)';
  toast.style.padding = '8px 16px';
  toast.style.background = 'rgba(106, 189, 64, 0.9)';
  toast.style.color = '#fff';
  toast.style.borderRadius = '4px';
  toast.style.boxShadow = '0 2px 8px rgba(0, 0, 0, 0.2)';
  toast.style.zIndex = '1000';
  toast.style.fontSize = '14px';
  toast.style.transition = 'opacity 0.3s ease-in-out';
  toast.style.opacity = '0';

  // 添加到DOM
  document.body.appendChild(toast);

  // 显示动画
  setTimeout(() => {
    toast.style.opacity = '1';
  }, 10);

  // 设置消失时间
  setTimeout(() => {
    toast.style.opacity = '0';
    setTimeout(() => {
      if (document.body.contains(toast)) {
        document.body.removeChild(toast);
      }
    }, 300);
  }, duration);
};

// 极简的复制功能，避免任何可能导致页面卡住的复杂逻辑
window.simpleCodeCopy = function(event, id) {
  // 防止事件冒泡
  if (event) {
    event.preventDefault();
    event.stopPropagation();
  }

  // 获取按钮元素
  const button = event.currentTarget;
  if (!button) return false;

  // 检查按钮是否已经被禁用（防止重复点击）
  if (button.disabled) {
    return false;
  }

  // 解除正在复制状态，允许再次点击
  button.setAttribute('data-copying', 'false');

  // 获取代码元素
  const codeElement = document.getElementById(id);
  if (!codeElement) {
    console.warn('没有找到ID为', id, '的代码元素');
    return false;
  }

  // 获取代码文本
  const codeText = codeElement.innerText || codeElement.textContent;
  if (!codeText || !codeText.trim()) {
    console.warn('代码元素内容为空');
    return false;
  }

  // 锁定按钮状态，防止重复点击
  const originalText = button.textContent;
  button.textContent = '复制中...';

  // 直接尝试使用 execCommand 方法，这是兼容性最好的方法
  try {
    const textArea = document.createElement('textarea');
    textArea.value = codeText.trim();

    // 确保在视口中但不可见
    textArea.style.position = 'fixed';
    textArea.style.left = '0';
    textArea.style.top = '0';
    textArea.style.width = '2em';
    textArea.style.height = '2em';
    textArea.style.opacity = '0';
    textArea.style.padding = '0';
    textArea.style.border = 'none';
    textArea.style.outline = 'none';
    textArea.style.boxShadow = 'none';
    textArea.style.background = 'transparent';

    document.body.appendChild(textArea);
    textArea.focus();
    textArea.select();

    const copySuccess = document.execCommand('copy');

    if (copySuccess) {
      // 复制成功后更新按钮文本
      button.textContent = '√ 已复制';

      // 使用Element UI的消息提示
      if (window.Vue && window.Vue.prototype && window.Vue.prototype.$message) {
        window.Vue.prototype.$message.success('已复制到剪贴板');
      }

      // 2秒后恢复按钮状态
      setTimeout(() => {
        button.textContent = originalText;
      }, 2000);
    } else {
      // 恢复按钮状态
      button.textContent = originalText;
      if (window.Vue && window.Vue.prototype && window.Vue.prototype.$message) {
        window.Vue.prototype.$message.error('复制失败');
      }
      // 如果 execCommand 不成功，尝试使用 Clipboard API
      tryClipboardAPI();
    }

    document.body.removeChild(textArea);
  } catch (e) {
    console.error('execCommand 复制方法失败:', e);
    button.textContent = originalText;

    // 尝试 Clipboard API 作为备选
    tryClipboardAPI();
  }

  // 如果前面的方法都失败，尝试使用 Clipboard API
  function tryClipboardAPI() {
    if (navigator && navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
      try {
        navigator.clipboard.writeText(codeText.trim())
            .then(() => {
              button.textContent = '√ 已复制';
              if (window.Vue && window.Vue.prototype && window.Vue.prototype.$message) {
                window.Vue.prototype.$message.success('已复制到剪贴板');
              }
              setTimeout(() => {
                button.textContent = originalText;
              }, 2000);
            })
            .catch(error => {
              console.error('Clipboard API 失败:', error);
              button.textContent = originalText;
              if (window.Vue && window.Vue.prototype && window.Vue.prototype.$message) {
                window.Vue.prototype.$message.error('复制失败');
              }

              // 最后的备选方法：提示用户手动复制
              showManualCopyPrompt();
            });
      } catch (error) {
        console.error('Clipboard API 错误:', error);
        button.textContent = originalText;

        // 最后的备选方法：提示用户手动复制
        showManualCopyPrompt();
      }
    } else {
      // 如果 Clipboard API 不可用，提示用户手动复制
      showManualCopyPrompt();
    }
  }

  // 显示手动复制提示，让用户知道可以手动复制
  function showManualCopyPrompt() {
    button.textContent = originalText;
    if (window.Vue && window.Vue.prototype && window.Vue.prototype.$message) {
      window.Vue.prototype.$message.info('请手动选择代码并使用Ctrl+C/⌘+C复制');
    } else {
      alert('请手动选择代码并使用Ctrl+C/⌘+C复制');
    }
  }

  return false;
};

// 确保在DOM加载后添加CSS和初始化复制功能
document.addEventListener('DOMContentLoaded', () => {
  // 添加全局样式
  const style = document.createElement('style');
  style.textContent = `
    .copy-toast {
      position: fixed;
      bottom: 60px;
      left: 50%;
      transform: translateX(-50%);
      padding: 8px 16px;
      background: rgba(82, 196, 26, 0.9);
      color: #fff;
      border-radius: 4px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
      z-index: 1000;
      font-size: 14px;
      transition: opacity 0.3s ease-in-out;
    }

    /* 修复流式渲染中复制按钮的样式 */
    .copy-btn[disabled] {
      opacity: 0.5;
      cursor: not-allowed;
    }

    /* 确保复制按钮的文本居中 */
    .copy-btn {
      text-align: center;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }
  `;
  document.head.appendChild(style);

  // 初始化所有复制按钮
  initializeCopyButtons();
});

// 定义初始化复制按钮的函数，可以在需要时重复调用
function initializeCopyButtons() {
  // 查找所有复制按钮
  const copyButtons = document.querySelectorAll('.copy-btn');
  copyButtons.forEach(button => {
    // 确保按钮可用
    button.disabled = false;

    // 重新绑定点击事件，确保事件处理程序是最新的
    const id = button.getAttribute('data-id');
    if (id) {
      button.onclick = function(event) {
        return window.simpleCodeCopy(event, id);
      };
    }
  });
}

// 创建容忍不完整 markdown 的 markdown-it 实例
const md = new MarkdownIt({
  html: false,        // 启用 HTML 标签
  breaks: true,      // 转换换行符为 <br>，适合流式内容
  linkify: true,     // 自动转换 URL 为链接
  typographer: true, // 启用一些语言无关的替换 + 引号美化
  highlight: function (str, lang) {// 自定义代码高亮
    // 生成唯一ID用于复制功能
    const id = 'code-' + Math.random().toString(36).substr(2, 9);

    // 清理输入字符串，移除前后空白字符但保留内部换行
    const cleanStr = str.trim();

    let highlighted;
    try {
      if (lang && hljs.getLanguage(lang)) {
        highlighted = hljs.highlight(cleanStr, { language: lang }).value;
      } else {
        // 对于没有指定语言或不支持的语言，使用自动检测
        const result = hljs.highlightAuto(cleanStr);
        highlighted = result.value;
      }
    } catch (error) {
      console.warn('Code highlighting failed:', error);
      highlighted = md.utils.escapeHtml(cleanStr);
    }

    // 移除高亮结果中可能的多余换行符
    highlighted = highlighted.trim();

    // 添加复制按钮的代码块包装，确保HTML结构紧凑
    const html = `<div class="code-block-container"><div class="code-block-header"><span class="code-language">${md.utils.escapeHtml(lang || 'text')}</span><button class="copy-btn" data-id="${id}" onclick="return window.simpleCodeCopy(event, '${id}')" type="button">复制</button></div><div class="hljs" id="${id}"><code class="language-${md.utils.escapeHtml(lang || 'text')}">${highlighted}</code></div></div>`;

    return html;
  }
});

// 添加自定义规则
md.use(markdownItTaskLists, {
  enabled: true,
  label: true,
  labelAfter: true
});

md.use(markdownItKatex, {
  throwOnError: false,
  errorColor: '#cc0000',
  displayMode: true, // 启用块级公式自动检测
  // 启用 LaTeX 语法支持
  macros: {
    "\\RR": "\\mathbb{R}",
    "\\NN": "\\mathbb{N}",
    "\\ZZ": "\\mathbb{Z}",
    "\\QQ": "\\mathbb{Q}",
    "\\CC": "\\mathbb{C}",
    "\\to": "\\rightarrow",
    "\\gets": "\\leftarrow",
    "\\implies": "\\implies",
    "\\iff": "\\iff",
    "\\Rightarrow": "\\Rightarrow",
    "\\Leftarrow": "\\Leftarrow",
    "\\Leftrightarrow": "\\Leftrightarrow"
  }
});

/**
 * Markdown 服务类
 * 提供容忍不完整 markdown 的渲染功能
 */
export class MarkdownService {
  /**
   * 渲染 markdown 文本为 HTML
   * 支持容忍不完整的 markdown 语法（如未闭合的代码块）
   * @param {string} rawMarkdown - 原始 markdown 文本
   * @returns {string} 渲染后的 HTML 字符串
   */
  render(rawMarkdown) {
    if (!rawMarkdown) return '';

    try {
      // 预处理：尝试恢复可能的换行符和转换LaTeX公式语法
      let processedMarkdown = rawMarkdown;

      // 处理流式渲染中的不完整列表，避免生成错误的HTML标签
      // 如果markdown以数字+点开头但没有后续内容，暂时不作为列表处理
      processedMarkdown = processedMarkdown.replace(/^\d+\.\s*$/gm, (match) => {
        // 如果只有 "1." 这样的内容，暂时转换为普通文本
        return match.replace('.', '．'); // 使用全角句号避免被识别为列表
      });

      // 预处理：直接处理LaTeX公式，避免markdown-it干扰
      let html = '';

      // 先临时替换反引号包裹的内容，避免在代码块中处理LaTeX公式
      const codePlaceholders = [];
      let placeholderIndex = 0;

      // 替换反引号包裹的行内代码
      processedMarkdown = processedMarkdown.replace(/`([^`\n]+)`/g, (match) => {
        const placeholder = `__CODE_PLACEHOLDER_${placeholderIndex}__`;
        codePlaceholders.push({ placeholder, content: match });
        placeholderIndex++;
        return placeholder;
      });

      // 替换反引号包裹的代码块（考虑可能的语言标识）
      processedMarkdown = processedMarkdown.replace(/```[\s\S]*?```/g, (match) => {
        const placeholder = `__CODE_BLOCK_PLACEHOLDER_${placeholderIndex}__`;
        codePlaceholders.push({ placeholder, content: match });
        placeholderIndex++;
        return placeholder;
      });

      // 先处理所有LaTeX公式，然后再处理markdown
      // 处理块级公式 $$...$$
      processedMarkdown = processedMarkdown.replace(/\$\$([\s\S]*?)\$\$/g, (match, formula) => {
        try {
          // 清理公式内容：移除多余的空白字符，但保留必要的空格
          const cleanFormula = formula.trim().replace(/\s+/g, ' ');
          return katex.renderToString(cleanFormula, {
            displayMode: true,
            throwOnError: false,
            strict: false
          });
        } catch (error) {
          console.error('Error rendering block formula:', error);
          return match;
        }
      });

      // 处理\[ ... \]格式的块公式
      processedMarkdown = processedMarkdown.replace(/\\\[([\s\S]*?)\\\]/g, (match, formula) => {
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

      // 处理行内公式 \( ... \)
      processedMarkdown = processedMarkdown.replace(/\\\(([\s\S]*?)\\\)/g, (match, formula) => {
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

      // 处理行内公式 $...$
      processedMarkdown = processedMarkdown.replace(/\$([^$\n]+)\$/g, (match, formula) => {
        try {
          return katex.renderToString(formula.trim(), {
            displayMode: false,
            throwOnError: false,
            strict: false
          });
        } catch (error) {
          console.error('Error rendering inline formula:', error);
          return match;
        }
      });

      // 恢复反引号包裹的内容
      codePlaceholders.forEach(({ placeholder, content }) => {
        processedMarkdown = processedMarkdown.replace(placeholder, content);
      });

      // 使用markdown-it渲染剩余内容（不包含katex插件，因为我们已经手动处理了）
      const mdWithoutKatex = new MarkdownIt({
        html: false,
        breaks: true,
        linkify: true,
        typographer: true,
        highlight: function (str, lang) {
          // 生成唯一ID用于复制功能
          const id = 'code-' + Math.random().toString(36).substr(2, 9);

          // 清理输入字符串，移除前后空白字符但保留内部换行
          const cleanStr = str.trim();

          let highlighted;
          try {
            if (lang && hljs.getLanguage(lang)) {
              highlighted = hljs.highlight(cleanStr, { language: lang }).value;
            } else {
              // 对于没有指定语言或不支持的语言，使用自动检测
              const result = hljs.highlightAuto(cleanStr);
              highlighted = result.value;
            }
          } catch (error) {
            console.warn('Code highlighting failed:', error);
            highlighted = md.utils.escapeHtml(cleanStr);
          }

          // 移除高亮结果中可能的多余换行符
          highlighted = highlighted.trim();

          // 添加复制按钮的代码块包装，确保HTML结构紧凑
          const html = `<div class="code-block-container"><div class="code-block-header"><span class="code-language">${md.utils.escapeHtml(lang || 'text')}</span><button class="copy-btn" data-id="${id}" onclick="return window.simpleCodeCopy(event, '${id}')" type="button">复制</button></div><div class="hljs" id="${id}"><code class="language-${md.utils.escapeHtml(lang || 'text')}">${highlighted}</code></div></div>`;

          return html;
        }
      });

      // 添加任务列表插件
      mdWithoutKatex.use(markdownItTaskLists, {
        enabled: true,
        label: true,
        labelAfter: true
      });

      html = mdWithoutKatex.render(processedMarkdown);

      // 简单的后处理：添加样式类
      html = html
          .replace(/<table>/g, '<div class="markdown-table-container"><table class="markdown-table">')
          .replace(/<\/table>/g, '</table></div>')
          .replace(/<h1>/g, '<h1 class="markdown-h1">')
          .replace(/<h2>/g, '<h2 class="markdown-h2">')
          .replace(/<h3>/g, '<h3 class="markdown-h3">')
          .replace(/<ul>/g, '<ul class="markdown-list">')
          .replace(/<ol>/g, '<ol class="markdown-list">')
          .replace(/<blockquote>/g, '<blockquote class="markdown-quote">')
          .replace(/<code>/g, '<code class="markdown-inline-code">')
          .replace(/<p>/g, '<p class="markdown-paragraph">');

      // 初始化复制按钮
      setTimeout(() => {
        if (typeof initializeCopyButtons === 'function') {
          initializeCopyButtons();
        }
      }, 0);

      return html;

    } catch (error) {
      console.error('Markdown rendering error:', error);
      // 返回原始文本作为fallback
      return md.utils.escapeHtml(String(rawMarkdown));
    }
  }
}

// 创建服务实例
export const markdownService = new MarkdownService();

