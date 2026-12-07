package cn.qingweico.modules.system.vo;

import com.alibaba.fastjson.annotation.JSONField;
import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Data;


/**
 * @author zhouqingwei
 */
@Data
public class SysUserPasswordVO {


    private String username;

    private String password;

    @JSONField(alternateNames = {"confirmpassword"})
    @JsonAlias("confirmpassword")
    private String confirm;
}
