# bmqa-vue

从同目录的 `问答.txt` 按文件分隔符还原，保留 Vue 2、Element UI 和原页面结构。文本仅列出文件名的 15 张 PNG 使用了占位图，拿到原图后可直接同名替换。

推荐使用 Node.js 22。先启动运行在 8099 端口的 `bmqa`，再执行：

```powershell
npm ci
npm run dev
```

在当前机器上可以执行 `.\dev.cmd`，它优先使用项目的 `.node-runtime/node.exe` 启动，适用于系统仍使用较旧 Node.js 的情况。

打开 [http://localhost:8080/docqa/](http://localhost:8080/docqa/)。开发服务器通过 `/api2` 代理后端请求。

```powershell
npm run build
```

发布时把 `dist` 放在站点的 `/docqa/` 下。Vue Router 的 history 模式需要把页面路由回退到 `/docqa/index.html`，同时将站点的 `/api/` 同源转发到后端。转发流式问答时关闭响应缓冲。

问答模型列表由后端配置提供。左侧的 PDF 转 Word 可以在本地的 `.env.local` 中设置。

| 环境变量 | 用途 |
| --- | --- |
| `VUE_APP_PDF_TO_WORD` | PDF 转 Word 地址 |
