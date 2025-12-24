package com.controller;


import com.annotation.IgnoreAuth;
import com.entity.ZhaopinxinxiEntity;
import com.service.ZhaopinxinxiService;
import com.utils.R;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;

@RestController
@RequestMapping("/api/zhaopin")
public class ZhaopinxinxiController {

    @Resource
    private ZhaopinxinxiService service;

    /**
     * 前台：查询招聘中列表
     */
    @IgnoreAuth
    @GetMapping("/list")
    public R list() {
        List<ZhaopinxinxiEntity> list = service.getAllRecruiting();
        return R.ok().put("data", list);
    }

    /**
     * 前台：按职位查询
     */
    @IgnoreAuth
    @GetMapping("/byZhiwei/{id}")
    public R byZhiwei(@PathVariable Long id) {
        return R.ok().put("data", service.getByZhiweiId(id));
    }

    /**
     * 前台：详情
     */
    @IgnoreAuth
    @GetMapping("/detail/{id}")
    public R detail(@PathVariable Long id) {
        return R.ok().put("data", service.getDetail(id));
    }

    /**
     * 管理端：新增
     */
    @PostMapping("/add")
    public R add(@RequestBody ZhaopinxinxiEntity entity, javax.servlet.http.HttpServletRequest request) {
        // 普通管理员只能发布自己部门的招聘信息
        Object roleObj = request.getSession().getAttribute("role");
        Object bumenObj = request.getSession().getAttribute("bumen");
        String role = roleObj == null ? "" : roleObj.toString();
        String bumen = bumenObj == null ? "" : bumenObj.toString();
        if (!"管理员".equals(role) && bumen.length() > 0) {
            entity.setBumen(bumen);
        }
        return service.add(entity) ? R.ok() : R.error("新增失败");
    }

    /**
     * 管理端：更新
     */
    @PutMapping("/update")
    public R update(@RequestBody ZhaopinxinxiEntity entity, javax.servlet.http.HttpServletRequest request) {
        // 普通管理员只能修改自己部门的招聘信息
        Object roleObj = request.getSession().getAttribute("role");
        Object bumenObj = request.getSession().getAttribute("bumen");
        String role = roleObj == null ? "" : roleObj.toString();
        String bumen = bumenObj == null ? "" : bumenObj.toString();
        if (!"管理员".equals(role) && entity.getId() != null) {
            ZhaopinxinxiEntity old = service.getDetail(entity.getId());
            if (old != null && bumen.length() > 0 && !bumen.equals(old.getBumen())) {
                return R.error("无权修改其他部门的招聘信息");
            }
        }
        return service.update(entity) ? R.ok() : R.error("更新失败");
    }

    /**
     * 管理端：删除
     */
    @DeleteMapping("/delete/{id}")
    public R delete(@PathVariable Long id, javax.servlet.http.HttpServletRequest request) {
        Object roleObj = request.getSession().getAttribute("role");
        Object bumenObj = request.getSession().getAttribute("bumen");
        String role = roleObj == null ? "" : roleObj.toString();
        String bumen = bumenObj == null ? "" : bumenObj.toString();
        if (!"管理员".equals(role) && id != null) {
            ZhaopinxinxiEntity old = service.getDetail(id);
            if (old != null && bumen.length() > 0 && !bumen.equals(old.getBumen())) {
                return R.error("无权删除其他部门的招聘信息");
            }
        }
        return service.delete(id) ? R.ok() : R.error("删除失败");
    }

    /**
     * 管理端：查看全部（含已截止）
     */
    @GetMapping("/admin/list")
    public R adminList(javax.servlet.http.HttpServletRequest request) {
        // 所有登录用户（管理员 + 普管）都能看到全公司的招聘信息列表
        // 具体能否修改/删除由 update、delete 接口按部门进一步校验
        return R.ok().put("data", service.getAll());
    }

}
