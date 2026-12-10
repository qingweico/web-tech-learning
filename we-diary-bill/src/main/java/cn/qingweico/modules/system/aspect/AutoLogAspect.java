package cn.qingweico.modules.system.aspect;

import cn.qingweico.common.aspect.annotation.AutoLog;
import cn.qingweico.common.system.api.ISysBaseAPI;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.stereotype.Component;

import javax.annotation.Resource;

/** Writes @AutoLog entries to the sys_log table used by the system log page. */
@Aspect
@Component
@Slf4j
public class AutoLogAspect {

    @Resource
    private ISysBaseAPI sysBaseAPI;

    @Around("@annotation(autoLog)")
    public Object record(ProceedingJoinPoint joinPoint, AutoLog autoLog) throws Throwable {
        Object result = joinPoint.proceed();
        try {
            sysBaseAPI.addLog(autoLog.value(), autoLog.logType(), null);
        } catch (Exception e) {
            log.warn("保存系统操作日志失败", e);
        }
        return result;
    }
}
