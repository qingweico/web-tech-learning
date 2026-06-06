package cn.qingweico.interceptor;

import cn.qingweico.exception.SemaphoreLimitException;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerExceptionResolver;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.json.MappingJackson2JsonView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.nio.charset.StandardCharsets;
import java.util.Collections;
import java.util.LinkedHashMap;

/**
 * @author zqw
 * @date 2026/3/14
 */
@Component
public class SemaphoreExceptionHandler implements HandlerExceptionResolver {


    @Override
    public ModelAndView resolveException(HttpServletRequest request,
                                         HttpServletResponse response,
                                         Object handler, Exception ex) {
        if (ex instanceof SemaphoreLimitException) {
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.setContentType(MediaType.APPLICATION_JSON_VALUE);
            response.setCharacterEncoding(StandardCharsets.UTF_8.toString());

            LinkedHashMap<String, Object> result = new LinkedHashMap<>();
            result.put("data", Collections.emptyMap());
            result.put("message", ex.getMessage());
            result.put("code", HttpStatus.TOO_MANY_REQUESTS.value());
            ModelAndView mv = new ModelAndView(new MappingJackson2JsonView(), result);
            mv.setStatus(HttpStatus.TOO_MANY_REQUESTS);
            return mv;
        }
        // 其它异常处理器处理
        return null;
    }
}
