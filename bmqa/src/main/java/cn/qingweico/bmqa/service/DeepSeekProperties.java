package cn.qingweico.bmqa.service;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.List;
import java.util.Set;

@ConfigurationProperties("bmqa.deepseek")
public record DeepSeekProperties(String baseUrl, String apiKey, String reasoningEffort, List<String> models) {

    private static final Set<String> SUPPORTED_MODELS = Set.of("deepseek-flash", "deepseek-v4-pro");

    public DeepSeekProperties {
        if (models == null || models.isEmpty() || models.stream().anyMatch(model -> !SUPPORTED_MODELS.contains(model))
                || models.stream().distinct().count() != models.size()) {
            throw new IllegalArgumentException("bmqa.deepseek.models 必须包含一个或两个不重复的受支持模型");
        }
        models = List.copyOf(models);
        if (!Set.of("low", "high", "max").contains(reasoningEffort)) {
            throw new IllegalArgumentException("bmqa.deepseek.reasoning-effort 必须是 low、high 或 max");
        }
    }

    public String defaultModel() {
        return models.get(0);
    }
}
