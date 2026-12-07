package cn.qingweico.common.exception;

import cn.qingweico.common.api.vo.Result;
import org.springframework.boot.autoconfigure.web.ErrorProperties;
import org.springframework.boot.autoconfigure.web.servlet.error.BasicErrorController;
import org.springframework.boot.web.servlet.error.DefaultErrorAttributes;
import org.springframework.boot.web.servlet.error.ErrorAttributes;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.Map;
import java.util.LinkedHashMap;


/**
 * @author zhouqingwei
 */
@Controller
public class BaseErrorControllerImpl extends BasicErrorController {


    @Override
    public ResponseEntity<Map<String, Object>> error(HttpServletRequest request) {
        HttpStatus status = getStatus(request);
        String message = status == HttpStatus.NOT_FOUND ? "请求的资源不存在" : "请求处理失败";
        Result<?> error = Result.error(status.value(), message);
        Map<String, Object> body = new LinkedHashMap<>();
        body.put("success", error.isSuccess());
        body.put("code", error.getCode());
        body.put("message", error.getMessage());
        body.put("timestamp", error.getTimestamp());
        return new ResponseEntity<>(body, status);
    }


    /**
     * 覆盖默认的HTML响应
     */
    @Override
    public ModelAndView errorHtml(HttpServletRequest request, HttpServletResponse response) {
        HttpStatus status = getStatus(request);
        response.setStatus(getStatus(request).value());
        Map<String, Object> model = getErrorAttributes(request,
                getErrorAttributeOptions(request, MediaType.TEXT_HTML));
        ModelAndView modelAndView = resolveErrorView(request, response, status, model);
        return (modelAndView == null ? new ModelAndView("error", model) : modelAndView);
    }


    public BaseErrorControllerImpl() {
        super(new DefaultErrorAttributes(), new ErrorProperties());
    }


    public BaseErrorControllerImpl(ErrorAttributes errorAttributes, ErrorProperties errorProperties) {
        super(errorAttributes, errorProperties);
    }


}
