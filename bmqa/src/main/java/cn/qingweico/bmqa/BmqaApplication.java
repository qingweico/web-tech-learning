package cn.qingweico.bmqa;

import cn.qingweico.bmqa.service.DeepSeekProperties;
import cn.qingweico.concurrent.pool.ThreadPoolBuilder;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Bean;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.ThreadPoolExecutor;

@SpringBootApplication
@EnableConfigurationProperties(DeepSeekProperties.class)
public class BmqaApplication {

    public static void main(String[] args) {
        SpringApplication.run(BmqaApplication.class, args);
    }

    @Bean(destroyMethod = "shutdownNow")
    ExecutorService backgroundExecutor() {
        ThreadPoolExecutor executor = (ThreadPoolExecutor) ThreadPoolBuilder.builder(32)
                .corePoolSize(8)
                .maxPoolSize(8)
                .threadPoolName("bmqa-background")
                .build();
        // Keep SSE and proofreading tasks off the servlet thread when the queue is full.
        executor.setRejectedExecutionHandler(new ThreadPoolExecutor.AbortPolicy());
        return executor;
    }
}
