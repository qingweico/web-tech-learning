package cn.qingweico.modules.system.aspect;

import cn.qingweico.common.aspect.annotation.AutoLog;
import cn.qingweico.common.system.api.ISysBaseAPI;
import org.junit.jupiter.api.Test;
import org.springframework.aop.aspectj.annotation.AspectJProxyFactory;
import org.springframework.test.util.ReflectionTestUtils;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;

class AutoLogAspectTest {

    @Test
    void annotatedOperationWritesSystemLog() {
        ISysBaseAPI baseAPI = mock(ISysBaseAPI.class);
        AutoLogAspect aspect = new AutoLogAspect();
        ReflectionTestUtils.setField(aspect, "sysBaseAPI", baseAPI);
        AspectJProxyFactory factory = new AspectJProxyFactory(new SampleOperation());
        factory.addAspect(aspect);

        SampleOperation proxy = factory.getProxy();
        assertEquals("done", proxy.run());
        verify(baseAPI).addLog("测试操作", 2, null);
    }

    static class SampleOperation {
        @AutoLog("测试操作")
        public String run() {
            return "done";
        }
    }
}
