package com.controller;

import com.annotation.IgnoreAuth;
import com.entity.ZhaopinxinxiEntity;
import com.service.ZhaopinxinxiService;
import com.utils.R;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.annotation.Resource;

/**
 * 兼容旧前端路由的招聘接口（/api/recruitment/** -> /api/zhaopin/**）
 * 前台展示使用，无需登录。
 */
@RestController
@RequestMapping("/api/recruitment")
public class RecruitmentCompatController {

    @Resource
    private ZhaopinxinxiService service;

    @IgnoreAuth
    @GetMapping("/list")
    public R list() {
        return R.ok().put("data", service.getAllRecruiting());
    }

    @IgnoreAuth
    @GetMapping("/byZhiwei/{id}")
    public R byZhiwei(@PathVariable Long id) {
        return R.ok().put("data", service.getByZhiweiId(id));
    }

    @IgnoreAuth
    @GetMapping("/detail/{id}")
    public R detail(@PathVariable Long id) {
        ZhaopinxinxiEntity entity = service.getDetail(id);
        return R.ok().put("data", entity);
    }
}


