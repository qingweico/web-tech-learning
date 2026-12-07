# bmqa

Spring Boot 3.5.3、JDK 17、Maven。默认监听 `127.0.0.1:8099`，上传和对话保存在启动目录的 `data/`，可用 `BMQA_DATA_DIR` 修改。默认按浏览器 Cookie 隔离本地数据，清除 Cookie 后会得到新的本地空间。

## 启动

首次构建前，用 JDK 17 在 `D:\Java\project-code\we-common-library` 执行 `mvn "-Dmaven.test.skip=true" install`，将共享库安装到本机 Maven 仓库。然后在本目录启动：

```powershell
java -version
mvn spring-boot:run
```

默认可上传文档并返回本地相关段落，适合检查上传、流式返回和历史记录。

## DeepSeek 官方 API

在启动后端的终端或 IDE 运行配置中设置 `DEEPSEEK_API_KEY`，然后重启后端。

```powershell
$env:DEEPSEEK_API_KEY = '<你的 DeepSeek API Key>'
mvn spring-boot:run
```

前端从后端读取 `application.yml` 中的模型列表，只支持 `deepseek-flash` 和 `deepseek-v4-pro`。可以保留一个模型或调整顺序，首项为默认模型。

```yaml
bmqa:
  deepseek:
    models:
      - deepseek-flash
      - deepseek-v4-pro
```

深度思考开关对应请求中的 `thinking.type`。开启后，后端将思考内容和正式回答分别流式返回。后续问答仅回传历史问题和正式回答。

| 可选环境变量 | 默认值 | 用途 |
| --- | --- | --- |
| `DEEPSEEK_BASE_URL` | `https://api.deepseek.com` | API 基础地址，后端会追加 `/chat/completions` |
| `DEEPSEEK_REASONING_EFFORT` | `high` | 开启思考时的强度，可选 `low`、`high`、`max` |

模型 API Key 由后端读取。

[DeepSeek 思考模式文档](https://api-docs.deepseek.com/zh-cn/guides/thinking_mode/)

- 文档提取支持 TXT、Markdown、CSV、PDF、Word、Excel 和 PowerPoint。PDF 需要可提取的文字层。JPG、PNG 问答依赖所选上游模型支持图片。单文件上限 10 MB。
- 图片或选中的文档摘录会发送给配置的模型服务。

## 前端接口

| 功能 | 方法与路径 |
| --- | --- |
| 上传 | `POST /api/doc/upload` |
| 可用模型 | `GET /api/docQA/models` |
| 问答与停止 | `POST /api/docQA/chat`、`POST /api/docQA/stop` |
| 兼容流式路径 | `POST /api/chat/stream`、`POST /api/chat/stream/close` |
| 查询历史 | `GET /api/history/dialogs`、`GET /api/history/dialog/detail`、`GET /api/history/max_qaIndex` |
| 修改历史 | `POST /api/history/save`、`POST /api/history/renameDialog`、`POST /api/history/deleteDialog`、`POST /api/history/deleteMsg` |
| 反馈 | `POST /api/feedback/liked`、`POST /api/feedback/disliked` |
