package cn.qingweico.bmqa.service;

import com.fasterxml.jackson.annotation.JsonProperty;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

@Service
public class HistoryService {

    private static final String COLLECTION = "dialogs";
    private final LocalData data;

    public HistoryService(LocalData data) {
        this.data = data;
    }

    public synchronized void save(String browser, SaveRequest request) throws IOException {
        if (request.qaIndex() == null || request.qaIndex() < 0) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "缺少有效的 qa_index");
        }

        Path path = data.file(browser, COLLECTION, request.dialogId());
        Dialog dialog = data.read(path, Dialog.class);
        List<Answer> messages = dialog == null ? new ArrayList<>() : new ArrayList<>(dialog.messages());
        Answer previous = messages.stream().filter(item -> item.qaIndex() == request.qaIndex()).findFirst().orElse(null);
        List<Attachment> attachments = request.attachments() == null ? List.of() : request.attachments();
        Answer answer = new Answer(request.qaIndex(), request.question(), request.rawText(), request.reasoning(),
                request.modelType(), attachments,
                request.liked() != null ? request.liked() : previous != null && previous.liked(),
                request.disliked() != null ? request.disliked() : previous != null && previous.disliked(),
                previous == null ? List.of() : previous.reasons(), previous == null ? "" : previous.customFeedback());
        messages.removeIf(item -> item.qaIndex() == answer.qaIndex());
        messages.add(answer);
        messages.sort(Comparator.comparingInt(Answer::qaIndex));
        String title = dialog == null ? title(request.question()) : dialog.title();
        data.write(path, new Dialog(request.dialogId(), title, Instant.now(), messages));
    }

    public synchronized List<Summary> list(String browser) throws IOException {
        Path directory = data.directory(browser, COLLECTION);
        if (!Files.isDirectory(directory)) {
            return List.of();
        }
        List<Summary> list = new ArrayList<>();
        try (var paths = Files.newDirectoryStream(directory, "*.json")) {
            for (Path path : paths) {
                Dialog dialog = data.read(path, Dialog.class);
                if (dialog != null) {
                    list.add(new Summary(dialog.dialogId(), dialog.title(), dialog.updatedAt()));
                }
            }
        }
        list.sort(Comparator.comparing(Summary::updatedAt).reversed());
        return list;
    }

    public synchronized List<Answer> detail(String browser, String dialogId) throws IOException {
        Dialog dialog = data.read(data.file(browser, COLLECTION, dialogId), Dialog.class);
        return dialog == null ? List.of() : dialog.messages();
    }

    public synchronized void rename(String browser, String dialogId, String title) throws IOException {
        if (title.isBlank() || title.length() > 200) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "标题长度必须在 1 到 200 个字符之间");
        }
        Path path = data.file(browser, COLLECTION, dialogId);
        Dialog dialog = requireDialog(path);
        data.write(path, new Dialog(dialogId, title.strip(), Instant.now(), dialog.messages()));
    }

    public synchronized void delete(String browser, String dialogId) throws IOException {
        Files.deleteIfExists(data.file(browser, COLLECTION, dialogId));
    }

    public synchronized void removeAnswer(String browser, String dialogId, int qaIndex) throws IOException {
        Path path = data.file(browser, COLLECTION, dialogId);
        Dialog dialog = requireDialog(path);
        List<Answer> remaining = dialog.messages().stream().filter(item -> item.qaIndex() != qaIndex).toList();
        data.write(path, new Dialog(dialogId, dialog.title(), Instant.now(), remaining));
    }

    public synchronized void feedback(String browser, FeedbackRequest request, boolean like) throws IOException {
        Path path = data.file(browser, COLLECTION, request.dialogId());
        Dialog dialog = requireDialog(path);
        Answer previous = dialog.messages().stream().filter(item -> item.qaIndex() == request.qaIndex())
                .findFirst().orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "问答不存在"));
        boolean liked = like ? request.liked() : previous.liked() && !request.disliked();
        boolean disliked = like ? previous.disliked() && !request.liked() : request.disliked();
        List<String> reasons = disliked ? (like ? previous.reasons() : request.reasons()) : List.of();
        String custom = disliked ? (like ? previous.customFeedback() : request.customFeedback()) : "";
        Answer updated = new Answer(previous.qaIndex(), previous.question(), previous.answer(), previous.reasoning(),
                previous.modelType(), previous.attachments(), liked, disliked, reasons, custom);
        List<Answer> messages = new ArrayList<>(dialog.messages());
        messages.set(messages.indexOf(previous), updated);
        data.write(path, new Dialog(dialog.dialogId(), dialog.title(), dialog.updatedAt(), messages));
    }

    private Dialog requireDialog(Path path) throws IOException {
        Dialog dialog = data.read(path, Dialog.class);
        if (dialog == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "对话不存在");
        }
        return dialog;
    }

    private static String title(String question) {
        if (question == null || question.isBlank()) {
            return "文档问答";
        }
        String oneLine = question.strip().replaceAll("\\s+", " ");
        return oneLine.codePoints().limit(40).collect(StringBuilder::new,
                StringBuilder::appendCodePoint, StringBuilder::append).toString();
    }

    public record Attachment(String fileName, String fileOSSID) {
    }

    public record SaveRequest(String dialogId, @JsonProperty("qa_index") Integer qaIndex, String question,
                              String rawText, String reasoning, String modelType, List<Attachment> attachments,
                              Boolean liked, Boolean disliked) {
    }

    public record FeedbackRequest(String dialogId, int qaIndex, boolean liked, boolean disliked,
                                  List<String> reasons, String customFeedback) {
    }

    public record Answer(int qaIndex, String question, String answer, String reasoning, String modelType,
                         List<Attachment> attachments, boolean liked, boolean disliked, List<String> reasons,
                         String customFeedback) {
    }

    public record Dialog(String dialogId, String title, Instant updatedAt, List<Answer> messages) {
    }

    public record Summary(String dialogId, String title, @JsonProperty("update_at") Instant updatedAt) {
    }
}
