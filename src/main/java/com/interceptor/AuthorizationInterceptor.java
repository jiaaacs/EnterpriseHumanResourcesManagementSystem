package com.interceptor;

import com.alibaba.fastjson.JSONObject;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.http.HttpStatus;

import com.entity.TokenEntity;
import com.service.TokenService;
import com.utils.R;

/**
 * 权限(Token)验证
 */
@Component
public class AuthorizationInterceptor implements HandlerInterceptor {

    public static final String LOGIN_TOKEN_KEY = "Token";

    @Autowired
    private TokenService tokenService;



    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {

        String uri = request.getRequestURI();
        String ctx = request.getContextPath();

        // ====== 0️⃣ 允許首頁入口（解決首次打開直接 401 的問題）======
        if ("/".equals(uri) || uri.equals(ctx) || uri.equals(ctx + "/") || uri.equals(ctx + "/index.html")) {
            return true;
        }

        // ====== 1️⃣ 放行前端页面 & 静态资源 ======
        if (
                uri.startsWith("/EHRMS/dist/") ||
                        uri.startsWith("/dist/") ||
                        uri.endsWith(".html") ||
                        uri.endsWith(".js") ||
                        uri.endsWith(".css") ||
                        uri.endsWith(".png") ||
                        uri.endsWith(".jpg") ||
                        uri.endsWith(".woff") ||
                        uri.endsWith(".ttf")
        ) {
            return true;
        }

        // ====== 2️⃣ 放行登录 / 注册接口 ======
        if (
                uri.contains("/login") ||
                        uri.contains("/register") ||
                        uri.contains("/resetPass")
        ) {
            return true;
        }

        // ====== 2.3️⃣ 放行文件上传（游客上传简历）======
        // 访客上传简历走 /file/upload，这里直接放行，避免被当成需要登录的后台接口
        if (uri.contains("/file/upload")) {
            return true;
        }

        // ====== 2.5️⃣ 放行招聘投递提交（游客投递）======
        // 防止某些部署场景下 context-path 或路由前缀导致 401，这里兜底放行所有包含 toudi/submit 的路径
        if (uri.contains("/recruitment/toudi/submit") || uri.contains("/zhaopin_toudi/submit")) {
            return true;
        }

        // ====== 3️⃣ 放行招聘前台接口（含兼容路由），同时考虑 context-path 前缀 ======
        if (uri.startsWith("/api/zhaopin") || uri.startsWith("/api/recruitment")
                || uri.startsWith(ctx + "/api/zhaopin") || uri.startsWith(ctx + "/api/recruitment")) {
            return true;
        }

        // ====== 4️⃣ OPTIONS 预检请求 ======
        if (request.getMethod().equals(RequestMethod.OPTIONS.name())) {
            response.setStatus(HttpStatus.OK.value());
            return false;
        }

        // ====== 5️⃣ Token 校验 ======
        String token = request.getHeader("Token");
        if (StringUtils.isNotBlank(token)) {
            TokenEntity tokenEntity = tokenService.getTokenEntity(token);
            if (tokenEntity != null) {
                request.getSession().setAttribute("userId", tokenEntity.getUserid());
                request.getSession().setAttribute("role", tokenEntity.getRole());
                request.getSession().setAttribute("tableName", tokenEntity.getTablename());
                request.getSession().setAttribute("username", tokenEntity.getUsername());
                request.getSession().setAttribute("bumen", tokenEntity.getBumen());
                return true;
            }
        }

        // ====== 6️⃣ 未登录 ======
        response.setCharacterEncoding("UTF-8");
        response.setContentType("application/json; charset=utf-8");
        response.getWriter().print(JSONObject.toJSONString(R.error(401, "请先登录")));
        return false;
    }


}
