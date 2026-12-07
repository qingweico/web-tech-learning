/**
 * 下载工具类 - 处理文档下载功能
 */
export class DownloadUtils {
  /**
   * 清理HTML内容，移除Vue.js绑定和事件处理器
   * @param {string} html - 原始HTML内容
   * @returns {string} 清理后的HTML内容
   */
  static cleanHtmlForDownload(html) {
    try {
      // 创建DOM解析器
      const parser = new DOMParser();
      const doc = parser.parseFromString(html, 'text/html');

      // 移除Vue.js绑定属性
      const elements = doc.querySelectorAll('*');
      elements.forEach(element => {
        // 移除Vue指令属性
        const attrsToRemove = [];
        for (let attr of element.attributes) {
          if (attr.name.startsWith('v-') ||
              attr.name.startsWith('@') ||
              attr.name.startsWith(':') ||
              attr.name === 'data-v-' ||
              attr.name.startsWith('data-v-')) {
            attrsToRemove.push(attr.name);
          }
        }
        attrsToRemove.forEach(attr => element.removeAttribute(attr));
      });

      // 移除可能的脚本和样式标签（如果有的话）
      const scripts = doc.querySelectorAll('script');
      scripts.forEach(script => script.remove());

      const styles = doc.querySelectorAll('style');
      styles.forEach(style => style.remove());

      return doc.body.innerHTML;
    } catch (e) {
      console.error('HTML清理失败:', e);
      return html;
    }
  }

  /**
   * 处理下载入口方法
   * @param {string} type - 下载类型 ('word' | 'pdf')
   * @param {string} answer - HTML内容（已经渲染好的）
   * @param {string} question - 问题标题
   * @param {Function} messageCallback - 消息提示回调函数
   */
  static handleDownload(type, answer, question, messageCallback = null) {
    if (!answer) return;

    // 清理HTML内容，移除可能的Vue.js绑定和事件处理器
    const cleanedHtml = this.cleanHtmlForDownload(answer);
    const title = question.substring(0, 30) + '...';  // 使用问题的前30个字符作为标题

    if (type === 'word') {
      this.downloadAsWord(cleanedHtml, title, messageCallback);
    } else if (type === 'pdf') {
      this.downloadAsPdf(cleanedHtml, title, messageCallback);
    }
  }

  /**
   * 下载为Word文档
   * @param {string} htmlContent - HTML内容（已经渲染好的）
   * @param {string} title - 文档标题
   * @param {Function} messageCallback - 消息提示回调函数
   */
  static downloadAsWord(htmlContent, title, messageCallback = null) {
    try {
      // 为Word文档格式化HTML内容
      const sanitizedContent = this.formatHtmlForWord(htmlContent);

      // 准备Word文档的HTML内容
      const wordContent = `
        <!DOCTYPE html>
        <html xmlns:o='urn:schemas-microsoft-com:office:office'
              xmlns:w='urn:schemas-microsoft-com:office:word'
              xmlns:v='urn:schemas-microsoft-com:vml'
              xmlns='http://www.w3.org/TR/REC-html40'>
        <head>
          <meta charset="utf-8">
          <title>${title}</title>
          <xml>
            <w:WordDocument>
              <w:View>Print</w:View>
              <w:Zoom>100</w:Zoom>
              <w:DoNotOptimizeForBrowser/>
            </w:WordDocument>
          </xml>
          <style>
            @page {
              size: A4;
              margin-top: 2.54cm;
              margin-bottom: 2.54cm;
              margin-left: 3.18cm;
              margin-right: 3.18cm;
              mso-header-margin: 2.54cm;
              mso-footer-margin: 2.54cm;
              mso-paper-source: 0;
            }
            body {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", SimSun, serif;
              font-size: 15pt; /* 小三号约等于15pt */
              line-height: 28pt; /* 固定值28磅 */
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
            }
            /* 文章标题 */
            h1.article-title {
              font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
              font-size: 16pt; /* 3号约等于16pt */
              font-weight: normal;
              text-align: center;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
            }
            /* 一级标题：方正小标宋，3号，居中 */
            h1, .heading-level-1 {
              font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
              font-size: 16pt; /* 3号约等于16pt */
              font-weight: normal;
              text-align: center;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
              page-break-after: avoid;
            }
            /* 二级标题：黑体，小三号 */
            h2, .heading-level-2 {
              font-family: "SimHei", "黑体", sans-serif;
              font-size: 15pt; /* 小三号约等于15pt */
              font-weight: bold;
              text-align: left;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
              page-break-after: avoid;
            }
            /* 三级标题：楷体，小三号 */
            h3, .heading-level-3 {
              font-family: "KaiTi", "楷体", "楷体_GB2312", serif;
              font-size: 15pt; /* 小三号约等于15pt */
              font-weight: bold;
              text-align: left;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
              page-break-after: avoid;
            }
            /* 四级标题：仿宋_GB2312，小三号 */
            h4, .heading-level-4 {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
              font-size: 15pt; /* 小三号约等于15pt */
              font-weight: bold;
              text-align: left;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
              page-break-after: avoid;
            }
            /* 五级及以下标题 */
            h5, h6, .heading-level-5 {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
              font-size: 15pt; /* 小三号约等于15pt */
              font-weight: bold;
              text-align: left;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
            }
            /* 正文段落 */
            p {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
              font-size: 15pt; /* 小三号约等于15pt */
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              text-align: left;
              text-indent: 2em; /* 首行缩进2字符 */
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
            }
            /* 英文字体 */
            span[lang="en"], .en {
              font-family: "Times New Roman", serif;
              font-size: 15pt; /* 小三号约等于15pt */
            }
            /* 自定义列表样式 */
            .custom-list-container {
              margin: 0pt;
              padding: 0;
            }
            .custom-list-item {
              margin: 0pt;
              padding: 0;
              line-height: 28pt;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
              /* 列表项缩进 */
              text-indent: 2em;
              padding-left: 1em;
            }
            /* 强调文本样式 */
            strong, b {
              font-weight: bold;
            }
            /* 避免换行问题 */
            div p {
              margin-top: 0pt;
              margin-bottom: 0pt;
              text-indent: 2em; /* 首行缩进2字符 */
            }
            /* 表格样式 */
            table {
              width: 100%;
              border-collapse: collapse;
              page-break-inside: avoid;
              margin: 8pt 0;
            }
            td, th {
              border: 1px solid #000000;
              padding: 4pt 8pt;
              color: #000000;
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", SimSun, serif;
              font-size: 15pt; /* 小三号约等于15pt */
              line-height: 28pt;
              text-align: left;
              vertical-align: top;
              /* Word特有的行距设置 */
              mso-line-height-rule: exactly;
              mso-line-height-alt: 28pt;
            }
            th {
              background-color: #f5f5f5;
              font-weight: bold;
              text-align: center;
            }

            /* 代码块样式 */
            pre {
              background-color: #f5f5f5;
              border: 1px solid #cccccc;
              padding: 8pt;
              margin: 8pt 0;
              white-space: pre-wrap;
              page-break-inside: avoid;
              font-family: "Courier New", monospace;
              font-size: 14pt;
              line-height: 20pt;
              color: #333333;
            }
            code {
              font-family: "Courier New", monospace;
              font-size: 14pt;
              background-color: #f0f0f0;
              padding: 2px 4px;
              border-radius: 3px;
            }

            /* 特定Word行距样式 */
            p, div, li, td, h1, h2, h3, h4, h5, h6 {
              mso-line-height-rule: exactly;
              line-height: 28pt;
            }

            /* 上标样式 */
            sup {
              vertical-align: super;
              font-size: 18pt; /* 上标字号较小 */
              line-height: normal; /* 避免行距过大影响上标 */
              position: relative;
              top: -0.3em; /* 微调位置 */
            }
          </style>
        </head>
        <body>
          ${sanitizedContent}
        </body>
        </html>
      `;

      // 创建Blob对象
      const blob = new Blob([wordContent], { type: 'application/msword;charset=utf-8' });
      const link = document.createElement('a');
      link.href = URL.createObjectURL(blob);
      link.download = `${title || '回答内容'}.doc`;

      // 触发下载
      document.body.appendChild(link);
      link.click();
      document.body.removeChild(link);

      if (messageCallback) {
        messageCallback.success('已开始下载Word文档');
      }
    } catch (error) {
      console.error('下载Word文档失败:', error);
      if (messageCallback) {
        messageCallback.error('下载Word文档失败');
      }
    }
  }

  /**
   * 下载为PDF文档
   * @param {string} htmlContent - HTML内容（已经渲染好的）
   * @param {string} title - 文档标题
   * @param {Function} messageCallback - 消息提示回调函数
   */
  static async downloadAsPdf(htmlContent, title, messageCallback = null) {
    try {

      // 步骤1: 为PDF格式化HTML内容
      const sanitizedContent = this.formatHtmlForPdf(htmlContent);

      // 创建PDF内容样式
      const pdfStyle = `
        @page {
          margin-top: 2.54cm;
          margin-bottom: 2.54cm;
          margin-left: 3.18cm;
          margin-right: 3.18cm;
        }
        body {
          font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", SimSun, serif;
          font-size: 15pt;
          line-height: 28pt;
          color: #000000;
          margin: 0;
          padding: 0;
        }
        /* 内容包装器添加额外的内边距保证边距 */
        .pdf-content-wrapper {
          padding: 2.54cm 3.18cm 2.54cm 3.18cm;
          box-sizing: border-box;
        }
        /* 文章标题 */
        h1.article-title {
          font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
          font-size: 16pt; /* 3号约等于16pt */
          font-weight: normal;
          text-align: center;
          margin-top: 0pt;
          margin-bottom: 0pt;
          line-height: 28pt;
          page-break-after: avoid;
        }
        /* 一级标题：方正小标宋，3号，居中 */
        h1, .heading-level-1 {
          font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
          font-size: 16pt; /* 3号 */
          font-weight: normal;
          text-align: center;
          color: #000000;
          page-break-after: avoid;
          margin-top: 0pt;
          margin-bottom: 0pt;
          line-height: 28pt;
        }
        /* 二级标题：黑体，小三号 */
        h2, .heading-level-2 {
          font-family: "SimHei", "黑体", sans-serif;
          font-size: 15pt; /* 小三号 */
          font-weight: bold;
          text-align: left;
          color: #000000;
          line-height: 28pt;
          margin-top: 0pt;
          margin-bottom: 0pt;
          page-break-after: avoid;
        }
        /* 三级标题：楷体，小三号 */
        h3, .heading-level-3 {
          font-family: "KaiTi", "楷体", "楷体_GB2312", serif;
          font-size: 15pt; /* 小三号 */
          font-weight: bold;
          text-align: left;
          color: #000000;
          line-height: 28pt;
          margin-top: 0pt;
          margin-bottom: 0pt;
          page-break-after: avoid;
        }
        /* 四级标题：仿宋_GB2312，小三号 */
        h4, .heading-level-4 {
          font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
          font-size: 15pt; /* 小三号 */
          font-weight: bold;
          text-align: left;
          color: #000000;
          line-height: 28pt;
          margin-top: 0pt;
          margin-bottom: 0pt;
          page-break-after: avoid;
        }
        /* 五级及以下标题 */
        h5, h6, .heading-level-5 {
          font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
          font-size: 15pt; /* 小三号 */
          font-weight: bold;
          text-align: left;
          color: #000000;
          line-height: 28pt;
          margin-top: 0pt;
          margin-bottom: 0pt;
        }
        p {
          margin-top: 0pt;
          margin-bottom: 0pt;
          color: #000000;
          text-indent: 2em; /* 首行缩进2字符 */
          line-height: 28pt;
        }
        /* 特殊处理markdown段落和换行 */
        .pdf-paragraph-wrapper {
          margin: 0pt;
          line-height: 28pt;
          text-indent: 2em; /* 首行缩进2字符 */
        }
        .pdf-line-break {
          display: block;
          margin: 0pt;
          line-height: 28pt;
        }
        /* 为参考资料添加特殊处理 */
        .pdf-line-break + strong,
        .pdf-line-break + b {
          display: block;
          margin-top: 0pt;
          line-height: 28pt;
        }
        table {
          width: 100%;
          border-collapse: collapse;
          page-break-inside: avoid;
        }
        td, th {
          border: 1px solid black;
          padding: 4pt;
          color: #000000;
          line-height: 28pt;
        }
        pre {
          background-color: #f5f5f5;
          padding: 0.5em;
          border: 1px solid #ccc;
          white-space: pre-wrap;
          page-break-inside: avoid;
          line-height: 28pt;
        }
        ul, ol {
          padding-left: 2em;
          margin: 0pt;
          line-height: 28pt;
        }
        li {
          margin: 0pt;
          color: #000000;
          line-height: 28pt;
          text-indent: 2em;
        }
        code {
          font-family: Courier, monospace;
        }

        /* 上标样式 */
        sup {
          vertical-align: super;
          font-size: 18pt; /* 上标字号较小 */
          line-height: normal;
          position: relative;
          top: -0.3em;
        }
      `;

      // 生成完整HTML
      const pdfHtml = `
        <!DOCTYPE html>
        <html>
        <head>
          <meta charset="utf-8">
          <title>${title}</title>
          <style>${pdfStyle}</style>
        </head>
        <body>
          <div class="pdf-content-wrapper">
            ${sanitizedContent}
          </div>
        </body>
        </html>
      `;

      // 步骤2: 使用新的方法生成PDF
      await this.generatePdfFromHtml(pdfHtml, title, messageCallback);
    } catch (error) {
      console.error('PDF生成初始化失败:', error);
      if (messageCallback) {
        messageCallback.error('PDF生成失败，请重试');
      }
    }
  }

  /**
   * 为PDF格式化HTML内容
   * @param {string} html - HTML内容（已经渲染好的）
   * @returns {string} 格式化后的HTML内容
   */
  static formatHtmlForPdf(html) {
    try {
      // 创建DOM解析器
      const parser = new DOMParser();
      const doc = parser.parseFromString(html, 'text/html');

      // 处理引用编号 [数字] 为上标格式
      const processTextNodes = (node) => {
        if (node.nodeType === Node.TEXT_NODE) {
          const text = node.nodeValue;
          if (text && text.includes('[')) {
            // 创建文档片段来存储处理后的内容
            const fragment = document.createDocumentFragment();

            // 拆分文本进行处理
            // 正则匹配：不在开头的[数字]（前面有字符）需要变为上标
            // 或者行首的[数字]保持原样
            const regex = /(\S*?)(\[\d+\])|\[\d+\]/g;
            let lastIndex = 0;
            let match;

            while ((match = regex.exec(text)) !== null) {
              // 添加匹配前的未处理文本
              if (match.index > lastIndex) {
                fragment.appendChild(document.createTextNode(text.substring(lastIndex, match.index)));
              }

              if (match[1]) {
                // 情况1: 文字+[数字] - 将[数字]作为上标
                // 先添加前面的文字
                fragment.appendChild(document.createTextNode(match[1]));

                // 创建上标元素
                const sup = document.createElement('sup');
                sup.textContent = match[2]; // [数字]部分
                fragment.appendChild(sup);
              } else {
                // 情况2: [数字]在段落开头或单独出现 - 保持原样
                fragment.appendChild(document.createTextNode(match[0]));
              }

              lastIndex = match.index + match[0].length;
            }

            // 添加剩余文本
            if (lastIndex < text.length) {
              fragment.appendChild(document.createTextNode(text.substring(lastIndex)));
            }

            // 替换原始节点
            if (fragment.childNodes.length > 0) {
              node.parentNode.replaceChild(fragment, node);
              return true;
            }
          }
        } else if (node.nodeType === Node.ELEMENT_NODE) {
          // 递归处理子节点
          const childNodes = Array.from(node.childNodes);
          for (let i = 0; i < childNodes.length; i++) {
            processTextNodes(childNodes[i]);
          }
        }
        return false;
      };

      // 遍历所有文本节点，处理引用编号
      processTextNodes(doc.body);

      // 处理有序列表和无序列表 - 使用自定义DIV替换OL/UL
      const lists = doc.querySelectorAll('.markdown-list');
      lists.forEach(list => {
        // 检查列表类型
        const isOrderedList = list.tagName.toLowerCase() === 'ol';

        // 创建新的容器 - 不使用列表标签
        const container = doc.createElement('div');
        container.className = 'custom-list-container';
        container.style.margin = '0.5em 0';
        container.style.padding = '0';

        // 处理列表项
        const listItems = list.querySelectorAll('li');
        listItems.forEach((li, index) => {
          // 改为单独的段落，不使用flex布局
          const paragraph = doc.createElement('p');
          paragraph.className = 'custom-list-item';
          paragraph.style.margin = '0.3em 0';
          paragraph.style.padding = '0';

          // 获取列表项内容，特别处理嵌套段落
          let itemContent = '';
          const paragraphs = li.querySelectorAll('p.markdown-paragraph');

          if (paragraphs.length > 0) {
            paragraphs.forEach((p, pIndex) => {
              // 获取段落内容
              let pContent = p.innerHTML;

              // 处理段落中的粗体标题与正文
              if (pContent.includes('<strong>') && pContent.includes('<br')) {
                // 将<br>替换为特殊分隔符
                pContent = pContent.replace(/<br\s*\/?>/gi, '@@LINE_BREAK@@');

                // 分离标题与内容
                const parts = pContent.split('@@LINE_BREAK@@');
                if (parts.length > 1) {
                  // 第一部分是标题
                  itemContent += parts[0] + ' ';
                  // 其余部分合并为正文
                  itemContent += parts.slice(1).join(' ');
                } else {
                  itemContent += pContent;
                }
              } else {
                // 普通段落，直接添加
                itemContent += pContent;
                // 如果不是最后一个段落，添加段落间空格
                if (pIndex < paragraphs.length - 1) {
                  itemContent += ' ';
                }
              }
            });
          } else {
            // 没有段落标签，获取直接内容
            itemContent = li.innerHTML;
          }

          // 根据列表类型添加序号或标记，直接作为文本
          const prefix = isOrderedList ? (index + 1) + '. ' : '• ';

          // 设置处理后的内容
          paragraph.innerHTML = prefix + itemContent;
          container.appendChild(paragraph);
        });

        // 替换原始列表
        list.parentNode.replaceChild(container, list);
      });

      // 处理其他markdown-paragraph类的段落
      const markdownParagraphs = doc.querySelectorAll('p.markdown-paragraph:not(li p)');
      markdownParagraphs.forEach(p => {
        // 获取内容，保留HTML格式
        let content = p.innerHTML;
        // 替换<br>标签为特殊标记
        content = content.replace(/<br\s*\/?>/gi, '<br clear="none" style="mso-special-character: line-break;" />');

        // 创建包装器
        const wrapper = doc.createElement('div');
        wrapper.className = 'pdf-paragraph-wrapper';
        wrapper.innerHTML = content;

        // 替换原始段落
        p.parentNode.replaceChild(wrapper, p);
      });

      // 获取处理后的HTML
      let processedHtml = doc.body.innerHTML;
      return processedHtml;
    } catch (e) {
      console.error('HTML清理失败:', e);
      return html;
    }
  }

  /**
   * 为Word文档格式化HTML内容
   * @param {string} content - HTML内容（已经渲染好的）
   * @returns {string} 格式化后的HTML内容
   */
  static formatHtmlForWord(content) {
    try {
      // 解析HTML内容
      const parser = new DOMParser();
      const processedDoc = parser.parseFromString(content, 'text/html');
      let processedHtml = content;

      // 处理标题级别 - 确保正确的标题层级
      const headings = processedDoc.querySelectorAll('h1, h2, h3, h4, h5, h6');
      headings.forEach(heading => {
        const level = parseInt(heading.tagName.charAt(1));

        // 根据标题级别设置不同的样式类
        if (level === 1) {
          heading.className = 'heading-level-1';
        } else if (level === 2) {
          heading.className = 'heading-level-2';
        } else if (level === 3) {
          heading.className = 'heading-level-3';
        } else if (level === 4) {
          heading.className = 'heading-level-4';
        } else {
          heading.className = 'heading-level-5';
        }
      });

      // 处理引用编号 [数字] 为上标格式
      const processTextNodes = (node) => {
        if (node.nodeType === Node.TEXT_NODE) {
          const text = node.nodeValue;
          if (text && text.includes('[')) {
            // 创建文档片段来存储处理后的内容
            const fragment = document.createDocumentFragment();

            // 拆分文本进行处理
            // 正则匹配：不在开头的[数字]（前面有字符）需要变为上标
            // 或者行首的[数字]保持原样
            const regex = /(\S*?)(\[\d+\])|\[\d+\]/g;
            let lastIndex = 0;
            let match;

            while ((match = regex.exec(text)) !== null) {
              // 添加匹配前的未处理文本
              if (match.index > lastIndex) {
                fragment.appendChild(document.createTextNode(text.substring(lastIndex, match.index)));
              }

              if (match[1]) {
                // 情况1: 文字+[数字] - 将[数字]作为上标
                fragment.appendChild(document.createTextNode(match[1]));

                // 创建上标元素
                const sup = document.createElement('sup');
                sup.textContent = match[2]; // [数字]部分
                fragment.appendChild(sup);
              } else {
                // 情况2: [数字]在段落开头或单独出现 - 保持原样
                fragment.appendChild(document.createTextNode(match[0]));
              }

              lastIndex = match.index + match[0].length;
            }

            // 添加剩余文本
            if (lastIndex < text.length) {
              fragment.appendChild(document.createTextNode(text.substring(lastIndex)));
            }

            // 替换原始节点
            if (fragment.childNodes.length > 0) {
              node.parentNode.replaceChild(fragment, node);
              return true;
            }
          }
        } else if (node.nodeType === Node.ELEMENT_NODE) {
          // 递归处理子节点
          const childNodes = Array.from(node.childNodes);
          for (let i = 0; i < childNodes.length; i++) {
            processTextNodes(childNodes[i]);
          }
        }
        return false;
      };

      // 遍历所有文本节点，处理引用编号
      processTextNodes(processedDoc.body);

      // 处理列表
      const lists = processedDoc.querySelectorAll('ul, ol');
      lists.forEach(list => {
        list.className = 'word-list';
      });

      // 处理列表项
      const listItems = processedDoc.querySelectorAll('li');
      listItems.forEach(li => {
        li.className = 'word-list-item';
      });

      // 处理表格
      const tables = processedDoc.querySelectorAll('table');
      tables.forEach(table => {
        table.className = 'word-table';
      });

      // 处理表格单元格
      const tableCells = processedDoc.querySelectorAll('td, th');
      tableCells.forEach(cell => {
        // 为表格单元格应用样式
        cell.style.border = '1px solid #000000';
        cell.style.padding = '4pt 8pt';
        cell.style.fontFamily = '"FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", SimSun, serif';
        cell.style.fontSize = '15pt';
        cell.style.lineHeight = '28pt';
        cell.style.verticalAlign = 'top';
      });

      // 处理代码块 - 移除头部和复制按钮，保留代码内容
      const codeBlockContainers = processedDoc.querySelectorAll('.code-block-container');
      codeBlockContainers.forEach(container => {
        // 找到代码内容部分（.hljs）
        const codeContent = container.querySelector('.hljs');
        if (codeContent) {
          // 创建新的pre元素，只包含代码内容
          const newPre = processedDoc.createElement('pre');
          newPre.className = 'word-code-block';
          newPre.innerHTML = codeContent.innerHTML;

          // 替换整个容器
          container.parentNode.replaceChild(newPre, container);
        }
      });

      // 处理剩余的普通pre标签
      const codeBlocks = processedDoc.querySelectorAll('pre:not(.word-code-block)');
      codeBlocks.forEach(pre => {
        pre.className = 'word-code-block';
      });

      // 处理行内代码
      const inlineCodes = processedDoc.querySelectorAll('code');
      inlineCodes.forEach(code => {
        // 移除可能的父级pre标签中的代码
        if (code.parentElement && code.parentElement.tagName !== 'PRE') {
          code.className = 'word-inline-code';
        }
      });

      // 处理段落
      const paragraphs = processedDoc.querySelectorAll('p');
      paragraphs.forEach(p => {
        if (!p.classList.contains('markdown-paragraph')) {
          p.className = 'word-paragraph';
        }
      });

      // 获取处理后的HTML
      processedHtml = processedDoc.body.innerHTML;

      // 清理Word不支持的特殊字符（如emoji等）
      processedHtml = this.cleanUnsupportedCharacters(processedHtml);

      return processedHtml;
    } catch (e) {
      console.error('Word文档HTML清理失败:', e);
      return content;
    }
  }

  /**
   * 清理Word不支持的特殊字符
   * @param {string} html - 包含特殊字符的HTML内容
   * @returns {string} 清理后的HTML内容
   */
  static cleanUnsupportedCharacters(html) {
    try {
      // 移除常见的emoji和特殊符号
      // Emoji Unicode范围：
      // U+1F600-U+1F64F (表情符号)
      // U+1F300-U+1F5FF (杂项符号和象形文字)
      // U+1F680-U+1F6FF (运输和地图符号)
      // U+2600-U+26FF (杂项符号)
      // U+2700-U+27BF (装饰符号)
      // 其他特殊符号

      let cleaned = html
          // 移除表情符号 (U+1F600-U+1F64F)
          .replace(/[\u{1F600}-\u{1F64F}]/gu, '')
          // 移除杂项符号和象形文字 (U+1F300-U+1F5FF)
          .replace(/[\u{1F300}-\u{1F5FF}]/gu, '')
          // 移除运输和地图符号 (U+1F680-U+1F6FF)
          .replace(/[\u{1F680}-\u{1F6FF}]/gu, '')
          // 移除杂项符号 (U+2600-U+26FF)
          .replace(/[\u{2600}-\u{26FF}]/gu, '')
          // 移除装饰符号 (U+2700-U+27BF)
          .replace(/[\u{2700}-\u{27BF}]/gu, '')
          // 移除箭头符号 (U+2190-U+21FF)
          .replace(/[\u{2190}-\u{21FF}]/gu, '')
          // 移除几何形状 (U+25A0-U+25FF)
          .replace(/[\u{25A0}-\u{25FF}]/gu, '')
          // 移除其他可能导致问题的特殊字符
          .replace(/[\u{2000}-\u{206F}]/gu, '') // 通用标点符号
          .replace(/[\u{FE00}-\u{FE0F}]/gu, '') // 变体选择器
          .replace(/[\u{1F900}-\u{1F9FF}]/gu, '') // 补充符号和象形文字
          .replace(/[\u{1FA70}-\u{1FAFF}]/gu, ''); // 更多符号

      return cleaned;
    } catch (e) {
      console.error('特殊字符清理失败:', e);
      return html;
    }
  }

  /**
   * 检测内容是否为markdown格式
   * @param {string} content - 待检测的内容
   * @returns {boolean} 是否为markdown
   */
  static isMarkdownContent(content) {
    // 检查是否包含典型的markdown语法特征
    const markdownPatterns = [
      /^#{1,6}\s+.+$/m,  // 标题
      /\*\*.*\*\*/,       // 粗体
      /\*.*\*/,           // 斜体
      /~~.*~~/,           // 删除线
      /`.*`/,             // 行内代码
      /```[\s\S]*?```/,   // 代码块
      /^\d+\.\s+.+$/m,    // 有序列表
      /^[-*+]\s+.+$/m,    // 无序列表
      /\[.*?\]\(.*?\)/,   // 链接
      /!\[.*?\]\(.*?\)/   // 图片
    ];

    // 如果内容包含HTML标签，则不是markdown
    if (/<[^>]+>/.test(content)) {
      return false;
    }

    // 如果匹配到markdown语法特征，则认为是markdown
    return markdownPatterns.some(pattern => pattern.test(content));
  }

  /**
   * 将markdown语法转换为HTML
   * @param {string} markdown - markdown文本
   * @returns {string} 转换后的HTML
   */
  static convertMarkdownToHtml(markdown) {
    try {
      let html = markdown;

      // 处理标题 - 确保正确的标题层级
      // H1: # 标题
      html = html.replace(/^# (.+)$/gm, '<h1>$1</h1>');
      // H2: ## 标题
      html = html.replace(/^## (.+)$/gm, '<h2>$1</h2>');
      // H3: ### 标题
      html = html.replace(/^### (.+)$/gm, '<h3>$1</h3>');
      // H4: #### 标题
      html = html.replace(/^#### (.+)$/gm, '<h4>$1</h4>');
      // H5: ##### 标题
      html = html.replace(/^##### (.+)$/gm, '<h5>$1</h5>');
      // H6: ###### 标题
      html = html.replace(/^###### (.+)$/gm, '<h6>$1</h6>');

      // 处理粗体 (**text** 或 __text__)
      html = html.replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
      html = html.replace(/__(.+?)__/g, '<strong>$1</strong>');

      // 处理斜体 (*text* 或 _text_)
      html = html.replace(/\*(.+?)\*/g, '<em>$1</em>');
      html = html.replace(/_(.+?)_/g, '<em>$1</em>');

      // 处理粗体斜体 (***text***)
      html = html.replace(/\*\*\*(.+?)\*\*\*/g, '<strong><em>$1</em></strong>');

      // 处理删除线 (~~text~~)
      html = html.replace(/~~(.+?)~~/g, '<del>$1</del>');

      // 处理下划线 (<u>text</u>)
      // 已经包含HTML标签，保持不变

      // 处理换行 (<br>)
      html = html.replace(/<br\s*\/?>/gi, '<br/>');

      // 处理有序列表
      // 将 1. 第一项 转换为 <ol><li>第一项</li></ol>
      html = html.replace(/^(\d+)\.\s+(.+)$/gm, '<li>$2</li>');
      // 包装连续的li为ol
      html = html.replace(/(<li>.*<\/li>\n?)+/g, '<ol>$&</ol>');

      // 处理无序列表
      // 将 - 第一项、* 第一项、+ 第一项 转换为 <ul><li>第一项</li></ul>
      html = html.replace(/^[-*+]\s+(.+)$/gm, '<li>$1</li>');
      // 包装连续的li为ul
      html = html.replace(/(<li>.*<\/li>\n?)+/g, '<ul>$&</ul>');

      // 处理嵌套列表 - 添加缩进
      // 这里简化处理，实际的嵌套列表需要更复杂的解析
      // 对于Word文档，我们可以通过CSS来处理缩进

      // 处理代码块 (```code```)
      html = html.replace(/```([\s\S]*?)```/g, '<pre><code>$1</code></pre>');

      // 处理行内代码 (`code`)
      html = html.replace(/`([^`]+)`/g, '<code>$1</code>');

      // 处理链接 [text](url)
      html = html.replace(/\[([^\]]+)\]\(([^)]+)\)/g, '<a href="$2">$1</a>');

      // 处理图片 ![alt](url)
      html = html.replace(/!\[([^\]]*)\]\(([^)]+)\)/g, '<img alt="$1" src="$2"/>');

      // 处理表格
      // 将markdown表格转换为HTML表格
      const tableRegex = /\|(.+)\|\n\|(?:-+)+\|\n((?:\|.+\|\n?)+)/g;
      html = html.replace(tableRegex, (match, headerRow, bodyRows) => {
        // 处理表头
        const headers = headerRow.split('|').map(cell => cell.trim()).filter(cell => cell);
        const headerHtml = headers.map(header => `<th>${header}</th>`).join('');

        // 处理表体
        const bodyHtml = bodyRows.trim().split('\n').map(row => {
          const cells = row.split('|').map(cell => cell.trim()).filter(cell => cell);
          const rowHtml = cells.map(cell => `<td>${cell}</td>`).join('');
          return `<tr>${rowHtml}</tr>`;
        }).join('');

        return `<table><thead><tr>${headerHtml}</tr></thead><tbody>${bodyHtml}</tbody></table>`;
      });

      // 处理段落 - 将连续的文本行包装为段落
      // 首先，确保标题和列表不被包装
      const lines = html.split('\n');
      const processedLines = [];
      let currentParagraph = [];

      for (let line of lines) {
        const trimmedLine = line.trim();

        // 如果是空行
        if (!trimmedLine) {
          if (currentParagraph.length > 0) {
            processedLines.push('<p>' + currentParagraph.join(' ') + '</p>');
            currentParagraph = [];
          }
          continue;
        }

        // 如果是标题、列表、代码块等特殊元素，直接添加
        if (trimmedLine.match(/^<h[1-6]>|^<ul>|^<ol>|^<li>|^<pre>|^<blockquote>/)) {
          if (currentParagraph.length > 0) {
            processedLines.push('<p>' + currentParagraph.join(' ') + '</p>');
            currentParagraph = [];
          }
          processedLines.push(line);
        } else {
          // 普通文本行，加入当前段落
          currentParagraph.push(trimmedLine);
        }
      }

      // 处理最后一段
      if (currentParagraph.length > 0) {
        processedLines.push('<p>' + currentParagraph.join(' ') + '</p>');
      }

      html = processedLines.join('\n');

      return html;
    } catch (e) {
      console.error('Markdown转换失败:', e);
      return markdown;
    }
  }

  /**
   * 加载PDF生成库
   * @returns {Promise} 返回加载完成的Promise
   */
  static async loadPdfLibrary() {
    return new Promise((resolve, reject) => {
      try {
        // 导入本地安装的html2pdf库
        import('html2pdf.js').then(module => {
          window.html2pdf = module.default;
          resolve();
        }).catch(error => {
          console.error('加载本地html2pdf库失败:', error);
          reject(error);
        });
      } catch (error) {
        console.error('导入html2pdf库出错:', error);
        reject(error);
      }
    });
  }

  /**
   * 生成PDF
   * @param {string} htmlContent - HTML内容
   * @param {string} title - 文档标题
   * @param {Function} messageCallback - 消息提示回调函数
   */
  static async generatePdfFromHtml(htmlContent, title, messageCallback = null) {

    try {
      // 加载所需的库
      await this.loadPdfLibrary();

      // 预处理HTML内容，修复嵌套标签问题
      let sanitizedContent = this.formatHtmlForPdf(htmlContent);

      // 添加完整的HTML结构和样式，特别指定行间距
      const pdfContent = `
        <html>
        <head>
          <style>
            body {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", SimSun, serif;
              font-size: 15pt; /* 小三号 */
              color: black;
              line-height: 28pt; /* 固定值28磅 */
              margin: 0;
              padding: 0;
            }
            /* 文章标题 */
            h1.article-title {
              font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
              font-size: 16pt; /* 3号 */
              font-weight: normal;
              text-align: center;
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
            }
            /* 一级标题：方正小标宋，3号，居中 */
            h1, .heading-level-1 {
              font-family: "FZXiaoBiaoSong-B05", "方正小标宋", SimSun, serif;
              font-size: 16pt; /* 3号 */
              font-weight: normal;
              text-align: center;
              color: black;
              line-height: 28pt;
              margin-top: 0pt;
              margin-bottom: 0pt;
            }
            /* 二级标题：黑体，小三号 */
            h2, .heading-level-2 {
              font-family: "SimHei", "黑体", sans-serif;
              font-size: 15pt; /* 小三号 */
              font-weight: bold;
              text-align: left;
              color: black;
              line-height: 28pt;
              margin-top: 0pt;
              margin-bottom: 0pt;
            }
            /* 三级标题：楷体，小三号 */
            h3, .heading-level-3 {
              font-family: "KaiTi", "楷体", "楷体_GB2312", serif;
              font-size: 15pt; /* 小三号 */
              font-weight: bold;
              text-align: left;
              color: black;
              line-height: 28pt;
              margin-top: 0pt;
              margin-bottom: 0pt;
            }
            /* 四级标题：仿宋_GB2312，小三号 */
            h4, .heading-level-4 {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
              font-size: 15pt; /* 小三号 */
              font-weight: bold;
              text-align: left;
              color: black;
              line-height: 28pt;
              margin-top: 0pt;
              margin-bottom: 0pt;
            }
            /* 五级及以下标题 */
            h5, h6, .heading-level-5 {
              font-family: "FangSong_GB2312", "仿宋_GB2312", FangSong, "仿宋", serif;
              font-size: 15pt; /* 小三号 */
              font-weight: bold;
              text-align: left;
              color: black;
              line-height: 28pt;
              margin-top: 0pt;
              margin-bottom: 0pt;
            }
            p {
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              text-align: left;
              text-indent: 2em; /* 首行缩进2字符 */
            }
            .custom-list-container {
              margin: 0pt;
              padding: 0;
            }
            .custom-list-item {
              margin: 0pt;
              padding: 0;
              line-height: 28pt;
              text-indent: 2em; /* 首行缩进2字符 */
              padding-left: 1em;
            }
            strong, b {
              font-weight: bold;
            }
            div p {
              margin-top: 0pt;
              margin-bottom: 0pt;
              line-height: 28pt;
              text-indent: 2em; /* 首行缩进2字符 */
            }
            /* 添加更多样式以确保一致的行间距 */
            div, span {
              line-height: 28pt;
            }

            /* 上标样式 */
            sup {
              vertical-align: super;
              font-size: 18pt;
              line-height: normal;
              position: relative;
              top: -0.3em;
            }
          </style>
        </head>
        <body>
          ${sanitizedContent}
        </body>
        </html>
      `;

      // 创建一个临时容器
      const container = document.createElement('div');
      container.innerHTML = pdfContent;
      document.body.appendChild(container);

      // 设置html2pdf选项
      const options = {
        filename: `${title || '文档'}.pdf`,
        image: { type: 'jpeg', quality: 1.0 },
        html2canvas: {
          scale: 2,
          letterRendering: true,
          useCORS: true,
          logging: false,
          scrollY: 0
        },
        jsPDF: {
          unit: 'mm',
          format: 'a4',
          orientation: 'portrait',
          compress: true
        },
        pagebreak: {
          mode: ['avoid-all', 'css', 'legacy'],
          before: '.page-break-before',
          after: '.page-break-after',
          avoid: '.page-break-inside'
        },
        margin: [25.4, 31.8, 25.4, 31.8], // [上, 右, 下, 左]，上下2.54厘米，左右3.18厘米
        enableLinks: true
      };

      // 确保window.html2pdf存在
      if (!window.html2pdf) {
        throw new Error('PDF生成库未加载，请检查网络连接或刷新页面');
      }

      // 生成PDF
      await window.html2pdf()
          .from(container)
          .set(options)
          .save();

      // 清理临时DOM元素
      document.body.removeChild(container);
      if (messageCallback) {
        messageCallback.success('已开始下载PDF文档！');
      }

    } catch (error) {
      console.error('生成PDF失败:', error);
      // 关闭加载提示
      if (messageCallback) {
        messageCallback.error('PDF生成失败，请重试');
      }
    }
  }
}

export default DownloadUtils;

