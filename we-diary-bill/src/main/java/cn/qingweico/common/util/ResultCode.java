package cn.qingweico.common.util;

/**
 * 响应码枚举, 参考HTTP状态码的语义
 */
public final class ResultCode {
	/**
	 * 未认证(签名错误)未授权
	 */
	public static final int UNAUTHORIZED = 401;
	/**
	 * token失效过期
	 */
	public static final int EXPIRED_TOKEN = 402;
	/**
	 * 禁止访问
	 */
	public static final int FORBIDDEN = 403;
	/**
	 * 接口不存在
	 */
	public static final int NOT_FOUND = 404;
	/**
	 * 重复登录
	 */
	public static final int DUPLICATE_LOGIN = 405;
	/**
	 * 参数错误
	 */
	public static final int PARAMETER_ERROR = 407;
	/**
	 * token无效
	 */
	public static final int TOKEN_INVALID = 413;
	/**
	 * token为空
	 */
	public static final int TOKEN_NULL = 414;
	/**
	 * 用户账号锁定
	 */
	public static final int USER_ACCOUNT_LOCK = 415;
	/**
	 * 用户不存在
	 */
	public static final int USER_NOT_EXIST = 416;

}
