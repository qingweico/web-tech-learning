package cn.qingweico.bmqa.service;

import cn.qingweico.model.HttpRequestEntity;
import cn.qingweico.network.NetworkUtils;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class ModelService {

    private final ObjectMapper mapper;
    private final String baseUrl;
    private final String apiKey;
    private final DeepSeekProperties properties;

    public ModelService(ObjectMapper mapper, DeepSeekProperties properties) {
        this.mapper = mapper;
        this.properties = properties;
        this.baseUrl = properties.baseUrl().strip().replaceFirst("/+$", "");
        this.apiKey = properties.apiKey().strip();
    }

    public boolean configured() {
        return !baseUrl.isBlank() && !apiKey.isBlank();
    }

    public String selectModel(String requested) {
        if (requested == null || requested.isBlank()) {
            return properties.defaultModel();
        }
        if (!properties.models().contains(requested)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "所选模型未启用");
        }
        return requested;
    }

    public void stream(String modelType, List<Message> messages, boolean thinking, DeltaSink sink)
            throws IOException, InterruptedException {
        request(modelType, messages, thinking, (status, body) -> readStream(status, body, sink));
    }

    private void readStream(int status, InputStream body, DeltaSink sink) throws IOException {
        try (var lines = new BufferedReader(new InputStreamReader(body, StandardCharsets.UTF_8))) {
            requireSuccess(status);
            sink.onOpen(body);
            boolean finished = false;
            String line;
            while (!Thread.currentThread().isInterrupted() && (line = lines.readLine()) != null) {
                if (!line.startsWith("data:")) {
                    continue;
                }
                String payload = line.substring(5).stripLeading();
                if (payload.isBlank()) {
                    continue;
                }
                if ("[DONE]".equals(payload)) {
                    return;
                }
                JsonNode data = mapper.readTree(payload);
                if (data.hasNonNull("error")) {
                    throw new IOException("模型服务返回错误事件");
                }
                JsonNode choice = data.path("choices").path(0);
                JsonNode delta = choice.path("delta");
                String reasoning = delta.path("reasoning_content").asText("");
                String content = delta.path("content").asText("");
                if (!reasoning.isEmpty() || !content.isEmpty()) {
                    sink.send(reasoning, content);
                }
                finished |= choice.hasNonNull("finish_reason");
            }
            if (!finished && !Thread.currentThread().isInterrupted()) {
                throw new IOException("上游流提前结束");
            }
        }
    }

    private void request(String modelType, List<Message> messages, boolean thinking,
                         HttpRequestEntity.StreamResponseHandler handler)
            throws IOException, InterruptedException {
        if (!configured()) {
            throw new IOException("尚未配置模型服务");
        }

        Map<String, Object> payload = new LinkedHashMap<>();
        payload.put("model", modelType);
        payload.put("messages", messages.stream()
                .map(message -> Map.of("role", message.role(), "content", message.content()))
                .toList());
        payload.put("stream", true);
        payload.put("thinking", Map.of("type", thinking ? "enabled" : "disabled"));
        if (thinking) {
            payload.put("reasoning_effort", properties.reasoningEffort());
        }
        HttpRequestEntity hre = HttpRequestEntity.builder()
                .requestUrl(baseUrl + "/chat/completions")
                .httpMethod(HttpMethod.POST)
                .requestHeaders(Map.of(
                        "Content-Type", "application/json",
                        "Accept", "text/event-stream",
                        "Authorization", "Bearer " + apiKey))
                .complexBody(payload)
                .callTimeoutMillis(120_000)
                .streamResponseHandler(handler)
                .build();
        try {
            NetworkUtils.httpRequest(hre);
        } catch (UncheckedIOException e) {
            if (e.getCause().getCause() instanceof InterruptedException interrupted) {
                throw interrupted;
            }
            throw e.getCause();
        }
    }

    private void requireSuccess(int status) throws IOException {
        if (status < 200 || status >= 300) {
            throw new IOException("模型服务 HTTP " + status);
        }
    }

    public record Message(String role, Object content) {
    }

    public interface DeltaSink {

        void onOpen(InputStream stream) throws IOException;

        void send(String reasoning, String content) throws IOException;
    }
}
