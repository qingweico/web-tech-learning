package cn.qingweico.bmqa.controller;

import cn.qingweico.bmqa.service.DeepSeekProperties;
import cn.qingweico.bmqa.service.DocumentService;
import cn.qingweico.bmqa.service.DocumentService.Upload;
import cn.qingweico.bmqa.service.DocQaService;
import cn.qingweico.bmqa.service.DocQaService.ChatRequest;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@RestController
@RequestMapping("/api")
public class DocQaController {

    private final DocumentService documents;
    private final DocQaService chat;
    private final DeepSeekProperties deepSeek;

    public DocQaController(DocumentService documents, DocQaService chat, DeepSeekProperties deepSeek) {
        this.documents = documents;
        this.chat = chat;
        this.deepSeek = deepSeek;
    }

    @GetMapping("/docQA/models")
    public ApiResult<List<String>> models() {
        return ApiResult.success(deepSeek.models());
    }

    @PostMapping(path = "/doc/upload", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public Upload upload(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                         @RequestParam("file") MultipartFile file) throws IOException {
        return documents.upload(browser, file);
    }

    @PostMapping(path = {"/docQA/chat", "/chat/stream"}, produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public SseEmitter chat(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                           @RequestBody ChatRequest request, HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-cache, no-transform");
        response.setHeader("X-Accel-Buffering", "no");
        return chat.chat(browser, request);
    }

    @PostMapping({"/docQA/stop", "/chat/stream/close"})
    public ApiResult<Void> stop(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                @RequestBody ChatRequest request) {
        chat.stop(browser, request);
        return ApiResult.success(null);
    }
}
