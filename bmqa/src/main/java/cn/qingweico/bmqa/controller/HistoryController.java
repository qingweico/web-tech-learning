package cn.qingweico.bmqa.controller;

import cn.qingweico.bmqa.service.HistoryService;
import cn.qingweico.bmqa.service.HistoryService.Answer;
import cn.qingweico.bmqa.service.HistoryService.FeedbackRequest;
import cn.qingweico.bmqa.service.HistoryService.SaveRequest;
import cn.qingweico.bmqa.service.HistoryService.Summary;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class HistoryController {

    private final HistoryService history;

    public HistoryController(HistoryService history) {
        this.history = history;
    }

    @PostMapping("/history/save")
    public ApiResult<Void> save(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                @RequestBody SaveRequest request) throws IOException {
        history.save(browser, request);
        return ApiResult.success(null);
    }

    @GetMapping("/history/dialogs")
    public ApiResult<List<Summary>> dialogs(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser)
            throws IOException {
        return ApiResult.success(history.list(browser));
    }

    @GetMapping("/history/dialog/detail")
    public ApiResult<List<Answer>> detail(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                           @RequestParam String dialogId) throws IOException {
        return ApiResult.success(history.detail(browser, dialogId));
    }

    @GetMapping("/history/max_qaIndex")
    public ApiResult<Map<String, Integer>> maxIndex(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                                    @RequestParam String dialogId) throws IOException {
        int maximum = history.detail(browser, dialogId).stream().mapToInt(Answer::qaIndex).max().orElse(-1);
        return ApiResult.success(Map.of("maxQaIndex", maximum));
    }

    @PostMapping("/history/deleteDialog")
    public ApiResult<Void> delete(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                  @RequestParam String dialogId) throws IOException {
        history.delete(browser, dialogId);
        return ApiResult.success(null);
    }

    @PostMapping("/history/renameDialog")
    public ApiResult<Void> rename(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                  @RequestParam String dialogId, @RequestParam String title) throws IOException {
        history.rename(browser, dialogId, title);
        return ApiResult.success(null);
    }

    @PostMapping("/history/deleteMsg")
    public ApiResult<Void> deleteMessage(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                         @RequestBody DeleteMessage request) throws IOException {
        history.removeAnswer(browser, request.dialogId(), request.qaIndex());
        return ApiResult.success(null);
    }

    @PostMapping("/feedback/liked")
    public ApiResult<Void> like(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                @RequestBody FeedbackRequest request) throws IOException {
        history.feedback(browser, request, true);
        return ApiResult.success(null);
    }

    @PostMapping("/feedback/disliked")
    public ApiResult<Void> dislike(@RequestAttribute(BrowserScope.ATTRIBUTE) String browser,
                                   @RequestBody FeedbackRequest request) throws IOException {
        history.feedback(browser, request, false);
        return ApiResult.success(null);
    }

    record DeleteMessage(String dialogId, int qaIndex) {
    }
}
