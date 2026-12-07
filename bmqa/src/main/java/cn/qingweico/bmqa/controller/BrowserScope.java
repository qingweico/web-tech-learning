package cn.qingweico.bmqa.controller;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseCookie;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.time.Duration;
import java.util.Arrays;
import java.util.UUID;

@Component
public class BrowserScope extends OncePerRequestFilter {

    public static final String ATTRIBUTE = "bmqaBrowserId";
    private static final String COOKIE = "bmqa_browser";

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getServletPath();
        return !path.startsWith("/api/") || "/api/docQA/models".equals(path);
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        Cookie[] cookies = request.getCookies();
        String browserId = cookies == null ? null : Arrays.stream(cookies)
                .filter(cookie -> COOKIE.equals(cookie.getName()))
                .map(Cookie::getValue)
                .filter(value -> value.matches("[a-f0-9]{32}"))
                .findFirst().orElse(null);
        if (browserId == null) {
            browserId = UUID.randomUUID().toString().replace("-", "");
            response.addHeader(HttpHeaders.SET_COOKIE, ResponseCookie.from(COOKIE, browserId)
                    .httpOnly(true).secure(request.isSecure()).sameSite("Strict").path("/")
                    .maxAge(Duration.ofDays(365)).build().toString());
        }
        request.setAttribute(ATTRIBUTE, browserId);
        chain.doFilter(request, response);
    }
}
