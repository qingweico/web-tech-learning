package cn.qingweico.modules.system.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import cn.qingweico.modules.system.entity.SysUserRole;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;

/**
 * <p>
 * 用户角色表 Mapper 接口
 * </p>
 *
 * @author zhouqingwei
 * @since 2018-12-21
 */
public interface SysUserRoleMapper extends BaseMapper<SysUserRole> {

	@Select("select role_code from sys_role where id in (select role_id from sys_user_role where user_id = (select id from sys_user where username=#{username}))  order by created desc")
	List<String> getRoleByUserName(@Param("username") String username);
}
