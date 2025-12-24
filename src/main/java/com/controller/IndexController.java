package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

/**
 * 根路径与首页转发控制器，避免首次访问返回 404/401。
 */
@Controller
public class IndexController {

    @RequestMapping({"/", "/index", "/index.html"})
    public String index() {
        // 重定向到前端构建产物，Spring 会自动带上 context-path (/EHRMS)
        return "redirect:/dist/index.html";
    }

    /**
     * 招聘展示页（避免前端按钮路径不一致导致 404）
     */
    @RequestMapping({
            "/recruitment",
            "/recruitment.html",
            "/joinus",
            "/joinus.html",
            "/admin/public/recruitment.html",
            "/admin/admin/public/recruitment.html",
            "/admin/admin/dist/recruitment.html"
    })
    public String recruitment() {
        return "redirect:/dist/recruitment.html";
    }

    /**
     * 招聘管理页直达
     */
    @RequestMapping({"/recruitment-manage", "/recruitment-manage.html"})
    public String recruitmentManage() {
        return "redirect:/dist/recruitment-manage.html";
    }
}

