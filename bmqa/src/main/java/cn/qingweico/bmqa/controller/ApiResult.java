package cn.qingweico.bmqa.controller;

public record ApiResult<T>(int code, String msg, T data) {

    public static <T> ApiResult<T> success(T data) {
        return new ApiResult<>(200, "success", data);
    }
}
