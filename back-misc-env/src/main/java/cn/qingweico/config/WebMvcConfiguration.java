package cn.qingweico.config;

import cn.qingweico.interceptor.SemaphoreExceptionHandler;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.HandlerExceptionResolver;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.util.List;

/**
 * @author zqw
 * @date 2026/3/14
 */
@Configuration
public class WebMvcConfiguration {
    @Bean
    public WebMvcConfigurer semaphoreExceptionWebMvcConfigurer() {
        return new WebMvcConfigurer() {
            @Override
            public void extendHandlerExceptionResolvers(List<HandlerExceptionResolver> resolvers) {
                resolvers.add(0, new SemaphoreExceptionHandler());
            }
        };
    }
}
