package cn.qingweico.modules.system.controller;


import cn.hutool.core.util.ObjectUtil;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.qingweico.common.api.vo.Result;
import cn.qingweico.common.aspect.annotation.LogLevelType;
import cn.qingweico.common.aspect.annotation.OperationLogDetail;
import cn.qingweico.common.aspect.annotation.OperationType;
import cn.qingweico.common.aspect.annotation.OperationUnit;
import cn.qingweico.common.constant.CommonConstant;
import cn.qingweico.common.system.api.ISysBaseAPI;
import cn.qingweico.common.system.query.QueryGenerator;
import cn.qingweico.common.system.util.JwtUtil;
import cn.qingweico.common.system.vo.LoginUser;
import cn.qingweico.common.util.PasswordUtil;
import cn.qingweico.common.util.encryption.RASUtil;
import cn.qingweico.common.util.excel.entity.params.ExportParams;
import cn.qingweico.common.util.excel.entity.params.ImportParams;
import cn.qingweico.common.util.excel.util.ExcelImportUtil;
import cn.qingweico.common.util.excel.web.entity.vo.NormalExcelConstants;
import cn.qingweico.common.util.excel.web.view.EasypoiSingleExcelView;
import cn.qingweico.common.util.oConvertUtils;
import cn.qingweico.modules.system.entity.SysUser;
import cn.qingweico.modules.system.entity.SysUserDepart;
import cn.qingweico.modules.system.entity.SysUserRole;
import cn.qingweico.modules.system.service.ISysUserRoleService;
import cn.qingweico.modules.system.service.ISysUserService;
import cn.qingweico.modules.system.vo.SysUserPasswordVO;
import cn.qingweico.modules.system.vo.SysUserRoleVO;
import cn.qingweico.common.util.CacheUtil;
import cn.qingweico.modules.shiro.vo.DefConstants;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authz.UnauthorizedException;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.apache.shiro.authz.annotation.RequiresRoles;
import org.springframework.dao.DuplicateKeyException;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.*;
import java.io.InputStream;

/**
 * <p>
 * 用户表 前端控制器
 * </p>
 *
 * @author zhouqingwei
 * @since 2018-12-20
 */
@Slf4j
@RestController
@RequestMapping("/sys/user")
public class SysUserController {

    @Resource
    private CacheUtil cacheUtil;

    @Resource
    private ISysBaseAPI sysBaseAPI;
    @Resource
    private ISysUserService sysUserService;
    @Resource
    private ISysUserRoleService sysUserRoleService;
    @Resource
    private ISysUserRoleService userRoleService;

    @GetMapping("/getGangTing")
    public Result<List<SysUser>> getGangting() {
        //岗亭账户集合
        Result<List<SysUser>> result = new Result<>();
        List<SysUser> gangTing = sysUserService.getGangTing();
        if (ObjectUtil.isEmpty(gangTing)) {
            result.setResult(null);
            result.setSuccess(false);
        } else {
            result.setResult(gangTing);
            result.setSuccess(true);
        }
        return result;
    }


    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public Result<IPage<SysUser>> queryPageList(SysUser user, @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                                @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize, HttpServletRequest req) {
        Result<IPage<SysUser>> result = new Result<IPage<SysUser>>();
        if (StringUtils.isNotBlank(user.getUsername())) {
            user.setUsername("*"+ user.getUsername() + "*");
        }

        if (StringUtils.isNotBlank(user.getRealname())) {
            user.setRealname("*"+ user.getRealname() + "*");
        }
        QueryWrapper<SysUser> queryWrapper = QueryGenerator.initQueryWrapper(user, req.getParameterMap());
        Page<SysUser> page = new Page<SysUser>(pageNo, pageSize);
        IPage<SysUser> pageList = sysUserService.page(page, queryWrapper);
        List<SysUser> list = pageList.getRecords();
        List<SysUser> temp = new ArrayList<>();
  /*      for (int i = 0; i < list.size(); i++) {
            try {
                if (StringUtils.isEmpty(list.get(i).getSignature())) {
                    temp.add(list.get(i));
                } else {

                    if (!RASUtil.verifySign(list.get(i).getSignature(), list.get(i).getUsername())) {
                        temp.add(list.get(i));
                    }
                }

            } catch (Exception e) {
                temp.add(list.get(i));
                log.error("查询用户, 签名校验错误---> {}", e.getMessage());
            }
        }*/
        list.removeAll(temp);
        pageList.setRecords(list);
        pageList.setTotal(pageList.getTotal() - temp.size());
        result.setSuccess(true);
        result.setResult(pageList);
        return result;
    }

	@RequiresRoles("admin")
	@RequestMapping(value = "/add", method = RequestMethod.POST)
    @OperationLogDetail(detail ="用户管理, 添加",level= LogLevelType.ONE,operationType = OperationType.INSERT,operationUnit = OperationUnit.USER)
    public Result<SysUser> add(@RequestBody JSONObject jsonObject) {
		Result<SysUser> result = new Result<SysUser>();
		String selectedRoles = jsonObject.getString("selectedroles");
		try {
            SysUser user = JSON.parseObject(jsonObject.toJSONString(), SysUser.class);
            //设置创建时间
            user.setCreated(new Date());
            String salt = oConvertUtils.randomGen(8);
            user.setSalt(salt);
            String passwordEncode = PasswordUtil.encrypt(user.getUsername(), user.getPassword(), salt);
            user.setPassword(passwordEncode);
            user.setStatus(1);
            user.setDelFlag("0");
            user.setSignature(RASUtil.sign(user.getUsername()));
            sysUserService.addUserWithRole(user, selectedRoles);
            result.success("添加成功！");
            sysBaseAPI.addLog("添加用户, name:  " + user.getUsername(), CommonConstant.LOG_TYPE_2, 1);
        } catch (Exception e) {
            log.error(e.getMessage(), e);
            result.error500("操作失败");
        }
		return result;
	}

	@RequestMapping(value = "/edit", method = RequestMethod.PUT)
    @OperationLogDetail(detail ="用户管理, 编辑",level= LogLevelType.ONE,operationType = OperationType.UPDATE,operationUnit = OperationUnit.USER)
    public Result<SysUser> edit(@RequestBody JSONObject jsonObject) {
        if (!SecurityUtils.getSubject().hasRole("admin")) {
            LoginUser principal = (LoginUser) SecurityUtils.getSubject().getPrincipal();
            if (!principal.getId().equals(jsonObject.getString("id"))) {
                throw new UnauthorizedException("只能修改自己的个人资料");
            }
            SysUser profile = new SysUser().setId(principal.getId())
                    .setAvatar(jsonObject.getString("avatar"))
                    .setBirthday(jsonObject.getDate("birthday"))
                    .setSex(jsonObject.getInteger("sex"))
                    .setEmail(jsonObject.getString("email"))
                    .setPhone(jsonObject.getString("phone"))
                    .setLastUpd(new Date());
            return sysUserService.updateById(profile) ? Result.ok("修改成功!") : Result.error("个人资料更新失败");
        }
		Result<SysUser> result = new Result<SysUser>();
		try {
			SysUser sysUser = sysUserService.getById(jsonObject.getString("id"));
			sysBaseAPI.addLog("编辑用户, id:  " +jsonObject.getString("id") , CommonConstant.LOG_TYPE_2, 2);
			if(sysUser==null) {
				result.error500("未找到对应实体");
			}else {
				SysUser user = JSON.parseObject(jsonObject.toJSONString(), SysUser.class);
				user.setLastUpd(new Date());
				//String passwordEncode = PasswordUtil.encrypt(user.getUsername(), user.getPassword(), sysUser.getSalt());
				user.setPassword(sysUser.getPassword());
				user.setSignature(RASUtil.sign(sysUser.getUsername()));
				String roles = jsonObject.getString("selectedroles");
                if (StringUtils.isNotEmpty(roles)) {
                    sysUserService.editUserWithRole(user, roles);
                }

                sysUserService.updateById(user);
				result.success("修改成功!");
			}
		} catch (Exception e) {
			log.error(e.getMessage(), e);
			result.error500("操作失败");
		}
		return result;
	}

	/**
	 * 删除用户
	 */
	@RequiresRoles("admin")
	@RequestMapping(value = "/delete", method = RequestMethod.DELETE)
    @OperationLogDetail(detail ="用户管理, 删除",level= LogLevelType.ONE,operationType = OperationType.DELETE,operationUnit = OperationUnit.USER)
    public Result<SysUser> delete(@RequestParam(name="id",required=true) String id) {
		Result<SysUser> result = new Result<SysUser>();
		// 定义SysUserDepart实体类的数据库查询LambdaQueryWrapper
		LambdaQueryWrapper<SysUserDepart> query = new LambdaQueryWrapper<SysUserDepart>();
		SysUser sysUser = sysUserService.getById(id);
		sysBaseAPI.addLog("删除用户, id:  " +id ,CommonConstant.LOG_TYPE_2, 3);
		if(sysUser==null) {
			result.error500("未找到对应实体");
		}else {
			// 当某个用户被删除时,删除其ID下对应的部门数据
			query.eq(SysUserDepart::getUserId, id);
			boolean ok = sysUserService.removeById(id);
			if(ok) {
				result.success("删除成功!");
			}
		}

		return result;
	}

	/**
	 * 批量删除用户
	 */
	@RequiresRoles("admin")
	@RequestMapping(value = "/deleteBatch", method = RequestMethod.DELETE)
    @OperationLogDetail(detail ="用户管理, 批量删除",level= LogLevelType.ONE,operationType = OperationType.DELETE,operationUnit = OperationUnit.USER)
    public Result<SysUser> deleteBatch(@RequestParam(name="ids",required=true) String ids) {
		// 定义SysUserDepart实体类的数据库查询对象LambdaQueryWrapper
		LambdaQueryWrapper<SysUserDepart> query = new LambdaQueryWrapper<SysUserDepart>();
		String[] idArry = ids.split(",");
		sysBaseAPI.addLog("批量删除用户,  id:  " +idArry.toString() ,CommonConstant.LOG_TYPE_2, 3);
		Result<SysUser> result = new Result<SysUser>();
		if(ids==null || "".equals(ids.trim())) {
			result.error500("参数不识别！");
		}else {
			this.sysUserService.removeByIds(Arrays.asList(ids.split(",")));
			// 当批量删除时,删除在SysUserDepart中对应的所有部门数据
			for(String id : idArry) {
				query.eq(SysUserDepart::getUserId, id);
			}
			result.success("删除成功!");
		}
		return result;
	}

	/**
	  * 冻结&解冻用户
	 * @param jsonObject
	 * @return
	 */
	@RequiresRoles("admin")
	@RequestMapping(value = "/frozenBatch", method = RequestMethod.PUT)
    @OperationLogDetail(detail ="用户管理, 冻结/解冻",level= LogLevelType.ONE,operationType = OperationType.UPDATE,operationUnit = OperationUnit.USER)
    public Result<SysUser> frozenBatch(@RequestBody JSONObject jsonObject) {
		Result<SysUser> result = new Result<SysUser>();
		try {
			String ids = jsonObject.getString("ids");
			String status = jsonObject.getString("status");
			String[] arr = ids.split(",");
			for (String id : arr) {
				if(oConvertUtils.isNotEmpty(id)) {
					this.sysUserService.update(new SysUser().setStatus(Integer.parseInt(status)),
							new UpdateWrapper<SysUser>().lambda().eq(SysUser::getId,id));
				}
			}
		} catch (Exception e) {
			log.error(e.getMessage(), e);
			result.error500("操作失败"+e.getMessage());
		}
		result.success("操作成功!");
		return result;

    }

    @RequestMapping(value = "/queryById", method = RequestMethod.GET)
    public Result<SysUser> queryById(@RequestParam(name = "id", required = true) String id) {
        Result<SysUser> result = new Result<SysUser>();
        SysUser sysUser = sysUserService.getById(id);
        if (sysUser == null) {
            result.error500("未找到对应实体");
        } else {
            result.setResult(sysUser);
            result.setSuccess(true);
        }
        return result;
    }

    @RequestMapping(value = "/queryUser", method = RequestMethod.GET)
    public Result<SysUser> queryUser() {
        //获取当前用户
        LoginUser user = (LoginUser) SecurityUtils.getSubject().getPrincipal();
        String id = user.getId();
        Result<SysUser> result = new Result<SysUser>();
        SysUser sysUser = sysUserService.getById(id);
        if (sysUser == null) {
            result.error500("未找到对应实体");
        } else {
            result.setResult(sysUser);
            result.setSuccess(true);
        }
        return result;
    }

    @RequestMapping(value = "/queryUserRole", method = RequestMethod.GET)
    public Result<List<String>> queryUserRole(@RequestParam(name = "userid", required = true) String userid) {
        Result<List<String>> result = new Result<>();
        List<String> list = new ArrayList<String>();
        List<SysUserRole> userRole = sysUserRoleService.list(new QueryWrapper<SysUserRole>().lambda().eq(SysUserRole::getUserId, userid));
        if (userRole == null || userRole.size() <= 0) {
            result.error500("未找到用户相关角色信息");
        } else {
            for (SysUserRole sysUserRole : userRole) {
                list.add(sysUserRole.getRoleId());
            }
            result.setSuccess(true);
            result.setResult(list);
        }
        return result;
    }


    /**
	  *  校验用户账号是否唯一<br>
	  *  可以校验其他 需要检验什么就传什么。。。
     *
     * @param sysUser
     * @return
     */
    @RequestMapping(value = "/checkOnlyUser", method = RequestMethod.GET)
    public Result<Boolean> checkOnlyUser(SysUser sysUser) {
        Result<Boolean> result = new Result<>();
        //如果此参数为false则程序发生异常
        result.setResult(true);
        try {
            //通过传入信息查询新的用户信息
            SysUser user = sysUserService.getOne(new QueryWrapper<SysUser>(sysUser));
            if (user != null) {
                result.setSuccess(false);
                result.setMessage("用户账号已存在");
                return result;
            }

        } catch (Exception e) {
            result.setSuccess(false);
            result.setMessage(e.getMessage());
            return result;
        }
        result.setSuccess(true);
        return result;
    }

    /**
     * 修改密码
     */
    @RequiresRoles("admin")
    @RequestMapping(value = "/changPassword", method = RequestMethod.PUT)
    @OperationLogDetail(detail ="用户管理, 修改密码",level= LogLevelType.ONE,operationType = OperationType.UPDATE,operationUnit = OperationUnit.USER)
    public Result<SysUser> changPassword(@RequestBody SysUserPasswordVO passwordChange, HttpServletResponse response) {
        if (StringUtils.isBlank(passwordChange.getPassword())
                || !passwordChange.getPassword().equals(passwordChange.getConfirm())) {
            return Result.error("请输入新密码并正确确认");
        }
        SysUser user = sysUserService.getUserByName(passwordChange.getUsername());
        if (user == null) {
            return Result.error("未找到该用户");
        }
        String salt = oConvertUtils.randomGen(8);
        String password = PasswordUtil.encrypt(user.getUsername(), passwordChange.getPassword(), salt);
        if (!sysUserService.updateById(new SysUser().setId(user.getId()).setSalt(salt).setPassword(password))) {
            return Result.error("密码重置失败");
        }
        LoginUser principal = (LoginUser) SecurityUtils.getSubject().getPrincipal();
        if (user.getId().equals(principal.getId())) {
            refreshPasswordSession(user, password, response);
        } else {
            cacheUtil.delete(CommonConstant.TOKEN_CACHE_NAME, CommonConstant.PREFIX_USER_TOKEN + user.getId());
        }
        return Result.ok("密码修改完成！");
    }






    /**
     * 查询所有用户所对应的角色信息
     *
     * @return
     */
    @RequestMapping(value = "/queryUserRoleMap", method = RequestMethod.GET)
    public Result<Map<String, String>> queryUserRole() {
        Result<Map<String, String>> result = new Result<>();
        Map<String, String> map = userRoleService.queryUserRole();
        result.setResult(map);
        result.setSuccess(true);
        return result;
    }

    /**
     * 导出excel
     *
     * @param request
     * @param
     */
    @RequestMapping(value = "/exportXls")
    public ModelAndView exportXls(SysUser sysUser,HttpServletRequest request) {
        // Step.1 组装查询条件
        QueryWrapper<SysUser> queryWrapper = QueryGenerator.initQueryWrapper(sysUser, request.getParameterMap());
        //Step.2 AutoPoi 导出Excel
        ModelAndView mv = new ModelAndView(new EasypoiSingleExcelView());
        List<SysUser> pageList = sysUserService.list(queryWrapper);
        //导出文件名称
        mv.addObject(NormalExcelConstants.FILE_NAME, "用户列表");
        mv.addObject(NormalExcelConstants.CLASS, SysUser.class);
		LoginUser user = (LoginUser) SecurityUtils.getSubject().getPrincipal();
        mv.addObject(NormalExcelConstants.PARAMS, new ExportParams("用户列表数据", "导出人:"+user.getRealname(), "导出信息"));
        mv.addObject(NormalExcelConstants.DATA_LIST, pageList);
        return mv;
    }

    /**
     * 通过excel导入数据
     *
     * @param request
     * @param response
     * @return
     */
    @RequiresRoles("admin")
    @RequestMapping(value = "/importExcel", method = RequestMethod.POST)
    public Result<?> importExcel(@RequestParam("file") MultipartFile file) {
        ImportParams params = new ImportParams();
        params.setTitleRows(2);
        params.setHeadRows(1);
        try (InputStream stream = file.getInputStream()) {
            List<SysUser> users = ExcelImportUtil.importExcel(stream, SysUser.class, params);
            if (users.isEmpty()) {
                return Result.error("导入文件没有用户数据");
            }
            for (SysUser user : users) {
                if (StringUtils.isBlank(user.getUsername()) || StringUtils.isBlank(user.getRealname())) {
                    return Result.error("登录账号和真实姓名不能为空");
                }
                String salt = oConvertUtils.randomGen(8);
                user.setSalt(salt);
                user.setPassword(PasswordUtil.encrypt(user.getUsername(), UUID.randomUUID().toString(), salt));
                user.setSignature(RASUtil.sign(user.getUsername()));
                user.setStatus(1);
                user.setDelFlag("0");
                user.setCreated(new Date());
            }
            if (!sysUserService.saveBatch(users)) {
                return Result.error("保存用户失败");
            }
            return Result.ok("成功导入 " + users.size() + " 个用户，请为新用户分配角色并设置初始密码");
        } catch (DuplicateKeyException e) {
            return Result.error("导入文件中存在重复的登录账号");
        } catch (Exception e) {
            log.error("导入用户失败", e);
            return Result.error("用户导入失败，请检查文件格式和内容");
        }
    }

    /**
	 * @功能: 根据id 批量查询
	 * @param userIds
	 * @return
	 */
	@RequestMapping(value = "/queryByIds", method = RequestMethod.GET)
	public Result<Collection<SysUser>> queryByIds(@RequestParam String userIds) {
		Result<Collection<SysUser>> result = new Result<>();
		String[] userId = userIds.split(",");
		Collection<String> idList = Arrays.asList(userId);
		Collection<SysUser> userRole = sysUserService.listByIds(idList);
		result.setSuccess(true);
		result.setResult(userRole);
		return result;
	}

	/**
	 * 首页密码修改
	 */
	@RequestMapping(value = "/updatePassword", method = RequestMethod.PUT)
    @OperationLogDetail(detail ="用户管理, 首页密码修改",level= LogLevelType.ONE,operationType = OperationType.UPDATE,operationUnit = OperationUnit.USER)
    public Result<SysUser> changPassword(@RequestBody JSONObject json, HttpServletResponse response) {
        LoginUser principal = (LoginUser) SecurityUtils.getSubject().getPrincipal();
        SysUser user = sysUserService.getById(principal.getId());
        String oldPassword = json.getString("oldpassword");
        if (user == null || StringUtils.isEmpty(oldPassword)
                || !Objects.equals(user.getPassword(), PasswordUtil.encrypt(user.getUsername(), oldPassword, user.getSalt()))) {
            return Result.error("旧密码输入错误");
        }

        String password = json.getString("password");
        if (StringUtils.isBlank(password)) {
            return Result.error("请输入新密码");
        }
        if (!password.equals(json.getString("confirmpassword"))) {
            return Result.error("两次输入密码不一致");
        }
        String newPassword = PasswordUtil.encrypt(user.getUsername(), password, user.getSalt());
        boolean updated = sysUserService.update(new SysUser().setPassword(newPassword), new LambdaQueryWrapper<SysUser>()
                .eq(SysUser::getId, user.getId()).eq(SysUser::getPassword, user.getPassword()));
        if (!updated) {
            return Result.error("密码已变更，请重新输入旧密码");
        }

        refreshPasswordSession(user, newPassword, response);
        return Result.ok("密码修改成功");
    }

    private void refreshPasswordSession(SysUser user, String password, HttpServletResponse response) {
        String token = JwtUtil.sign(user.getUsername(), user.getId(), "", "", password);
        cacheUtil.put(CommonConstant.TOKEN_CACHE_NAME, CommonConstant.PREFIX_USER_TOKEN + user.getId(), token);
        response.setHeader(DefConstants.X_ACCESS_TOKEN, token);
        response.setHeader("Access-Control-Expose-Headers", DefConstants.X_ACCESS_TOKEN);
    }

    @RequestMapping(value = "/userRoleList", method = RequestMethod.GET)
    public Result<IPage<SysUser>> userRoleList(@RequestParam(name="pageNo", defaultValue="1") Integer pageNo,
                                               @RequestParam(name="pageSize", defaultValue="10") Integer pageSize, HttpServletRequest req) {
        Result<IPage<SysUser>> result = new Result<IPage<SysUser>>();
        Page<SysUser> page = new Page<SysUser>(pageNo, pageSize);
        String roleId = req.getParameter("roleId");
        String username = req.getParameter("username");
        IPage<SysUser> pageList = sysUserService.getUserByRoleId(page,roleId,username);
        List<SysUser> list = pageList.getRecords();
        List<SysUser> temp = new ArrayList<>();
        for (SysUser sysUser: list) {
            if (StringUtils.isEmpty(sysUser.getSignature())) {
                temp.add(sysUser);
            } else {
                try {
                    if (!RASUtil.verifySign(sysUser.getSignature(),sysUser.getUsername())) {
                        temp.add(sysUser);
                    }
                } catch ( Exception e) {
                    temp.add(sysUser);
                    log.error("根据角色名称查询用户签名校验错误---> {}", e.getMessage());
                }

            }
        }
        list.removeAll(temp);
        pageList.setRecords(list);
        pageList.setTotal(pageList.getTotal() - temp.size());
        result.setSuccess(true);
        result.setResult(pageList);
        return result;
    }

    /**
     * 给指定角色添加用户
     *
     * @param
     * @return
     */
    @RequiresRoles("admin")
    @RequestMapping(value = "/addSysUserRole", method = RequestMethod.POST)
    @OperationLogDetail(detail ="用户管理, 角色添加用户",level= LogLevelType.ONE,operationType = OperationType.INSERT,operationUnit = OperationUnit.USER)
    public Result<String> addSysUserRole(@RequestBody SysUserRoleVO sysUserRoleVO) {
        Result<String> result = new Result<String>();
        try {
            String sysRoleId = sysUserRoleVO.getRoleId();
            for(String sysUserId:sysUserRoleVO.getUserIdList()) {
                SysUserRole sysUserRole = new SysUserRole(sysUserId,sysRoleId);
                QueryWrapper<SysUserRole> queryWrapper = new QueryWrapper<SysUserRole>();
                queryWrapper.eq("role_id", sysRoleId).eq("user_id",sysUserId);
                SysUserRole one = sysUserRoleService.getOne(queryWrapper);
                if(one==null){
                    sysUserRoleService.save(sysUserRole);
                }

            }
            result.setMessage("添加成功!");
            result.setSuccess(true);
            return result;
        }catch(Exception e) {
            log.error(e.getMessage(), e);
            result.setSuccess(false);
            result.setMessage("出错了: " + e.getMessage());
            return result;
        }
    }
    /**
     *   删除指定角色的用户关系
     * @param
     * @return
     */
    @RequiresRoles("admin")
    @RequestMapping(value = "/deleteUserRole", method = RequestMethod.DELETE)
    @OperationLogDetail(detail ="用户管理, 删除指定角色的用户",level= LogLevelType.ONE,operationType = OperationType.DELETE,operationUnit = OperationUnit.USER)
    public Result<SysUserRole> deleteUserRole(@RequestParam(name="roleId") String roleId,
                                                    @RequestParam(name="userId",required=true) String userId
    ) {
        Result<SysUserRole> result = new Result<SysUserRole>();
        try {
            QueryWrapper<SysUserRole> queryWrapper = new QueryWrapper<SysUserRole>();
            queryWrapper.eq("role_id", roleId).eq("user_id",userId);
            sysUserRoleService.remove(queryWrapper);
            result.success("删除成功!");
        }catch(Exception e) {
            log.error(e.getMessage(), e);
            result.error500("删除失败！");
        }
        return result;
    }

    /**
     * 批量删除指定角色的用户关系
     *
     * @param
     * @return
     */
    @RequiresRoles("admin")
    @RequestMapping(value = "/deleteUserRoleBatch", method = RequestMethod.DELETE)
    @OperationLogDetail(detail ="用户管理, 批量删除指定角色的用户",level= LogLevelType.ONE,operationType = OperationType.DELETE,operationUnit = OperationUnit.USER)
    public Result<SysUserRole> deleteUserRoleBatch(
            @RequestParam(name="roleId") String roleId,
            @RequestParam(name="userIds",required=true) String userIds) {
        Result<SysUserRole> result = new Result<SysUserRole>();
        try {
            QueryWrapper<SysUserRole> queryWrapper = new QueryWrapper<SysUserRole>();
            queryWrapper.eq("role_id", roleId).in("user_id",Arrays.asList(userIds.split(",")));
            sysUserRoleService.remove(queryWrapper);
            result.success("删除成功!");
        }catch(Exception e) {
            log.error(e.getMessage(), e);
            result.error500("删除失败！");
        }
        return result;
    }

    /**
     * 部门用户列表
     */
    @RequestMapping(value = "/departUserList", method = RequestMethod.GET)
    public Result<IPage<SysUser>> departUserList(@RequestParam(name="pageNo", defaultValue="1") Integer pageNo,
                                                 @RequestParam(name="pageSize", defaultValue="10") Integer pageSize, HttpServletRequest req) {
        Result<IPage<SysUser>> result = new Result<IPage<SysUser>>();
        Page<SysUser> page = new Page<SysUser>(pageNo, pageSize);
        String depId = req.getParameter("depId");
        String username = req.getParameter("username");
        IPage<SysUser> pageList = sysUserService.getUserByDepId(page,depId,username);
        result.setSuccess(true);
        result.setResult(pageList);
        return result;
    }







	/**
	 * 根据用户名或手机号查询用户信息
	 * @param
	 * @return
	 */
	@GetMapping("/querySysUser")
	public Result<Map<String, Object>> querySysUser(SysUser sysUser) {
        String phone = sysUser.getPhone();
        String username = sysUser.getUsername();
        Result<Map<String, Object>> result = new Result<>();
        Map<String, Object> map = new HashMap<>(16);
        if (oConvertUtils.isNotEmpty(phone)) {
            SysUser user = sysUserService.getUserByPhone(phone);
            if (user != null) {
                map.put("username", user.getUsername());
                map.put("phone", user.getPhone());
                result.setSuccess(true);
                result.setResult(map);
                return result;
            }
        }
		if (oConvertUtils.isNotEmpty(username)) {
			SysUser user = sysUserService.getUserByName(username);
			if(user!=null) {
				map.put("username",user.getUsername());
				map.put("phone",user.getPhone());
				result.setSuccess(true);
				result.setResult(map);
				return result;
			}
		}
		result.setSuccess(false);
		result.setMessage("验证失败");
		return result;
	}

    /**
     * 解决token过期后, 客户端同时发送多个请求问题,  此时只有一个请求可以被设置为refresh token
     * 其他请求的token与缓存中的token不一致, 导致出错
     * 此方法为 定时心跳请求
     * @return
     */
	@GetMapping("/heartBeat")
    public Result userHeartBeat(){
        return Result.ok();
    }

	/**
	 * 用户更改密码
	 */
//	@GetMapping("/passwordChange")
//	public Result<SysUser> passwordChange(@RequestParam(name="username")String username,
//										  @RequestParam(name="password")String password,
//			                              @RequestParam(name="smscode")String smscode,
//			                              @RequestParam(name="phone") String phone) {
//        Result<SysUser> result = new Result<SysUser>();
//        SysUser sysUser=new SysUser();
//        Object object= redisUtil.get(phone);
//        if(null==object) {
//        	result.setMessage("更改密码失败");
//            result.setSuccess(false);
//        }
//        if(!smscode.equals(object)) {
//        	result.setMessage("更改密码失败");
//            result.setSuccess(false);
//        }
//        sysUser = this.sysUserService.getOne(new LambdaQueryWrapper<SysUser>().eq(SysUser::getUsername,username));
//        if (sysUser == null) {
//            result.setMessage("未找到对应实体");
//            result.setSuccess(false);
//            return result;
//        } else {
//            String salt = oConvertUtils.randomGen(8);
//            sysUser.setSalt(salt);
//            String passwordEncode = PasswordUtil.encrypt(sysUser.getUsername(), password, salt);
//            sysUser.setPassword(passwordEncode);
//            this.sysUserService.updateById(sysUser);
//            result.setSuccess(true);
//            result.setMessage("密码修改完成！");
//            return result;
//        }
//    }


    /**
     * 根据TOKEN获取用户的部分信息(返回的数据是可供表单设计器使用的数据)
     *
     * @return
     */
    @GetMapping("/getUserSectionInfoByToken")
    public Result<?> getUserSectionInfoByToken(HttpServletRequest request, @RequestParam(name = "token", required = false) String token) {
        try {
            String username = null;
            // 如果没有传递token, 就从header中获取token并获取用户信息
            if (oConvertUtils.isEmpty(token)) {
                username = JwtUtil.getUserNameByToken(request);
            } else {
                username = JwtUtil.getUsername(token);
            }

            log.info(" ------ 通过令牌获取部分用户信息, 当前用户:  " + username);

            // 根据用户名查询用户信息
            SysUser sysUser = sysUserService.getUserByName(username);
            Map<String, Object> map = new HashMap<>(16);
            map.put("sysUserId", sysUser.getId());
            // 当前登录用户登录账号
            map.put("sysUserCode", sysUser.getUsername());
            // 当前登录用户真实名称
            map.put("sysUserName", sysUser.getRealname());
            // 当前登录用户部门编号
            map.put("sysOrgCode", sysUser.getOrgCode());

            log.info(" ------ 通过令牌获取部分用户信息, 已获取的用户信息:  " + map);

            return Result.ok(map);
        } catch (Exception e) {
            log.error(e.getMessage(), e);
            return Result.error(500, "查询失败:" + e.getMessage());
        }
	}

}
