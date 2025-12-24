package com.controller;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.ZhaopinToudiEntity;
import com.entity.ZhaopinxinxiEntity;
import com.service.ZhaopinToudiService;
import com.service.ZhaopinxinxiService;
import com.service.YuangongService;
import com.entity.YuangongEntity;
import com.utils.R;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;

/**
 * 招聘投递
 */
@RestController
@RequestMapping("/api/recruitment/toudi")
public class ZhaopinToudiController {

    @Autowired
    private ZhaopinToudiService zhaopinToudiService;

    @Autowired
    private ZhaopinxinxiService zhaopinxinxiService;

    @Autowired
    private YuangongService yuangongService;

    /**
     * 游客提交投递
     */
    @IgnoreAuth
    @PostMapping("/submit")
    public R submit(@RequestBody ZhaopinToudiEntity entity) {
        if (entity.getZhaopinId() == null) {
            return R.error("缺少招聘ID");
        }
        if (StringUtils.isBlank(entity.getXingming()) || StringUtils.isBlank(entity.getLianxidianhua())) {
            return R.error("姓名和联系电话必填");
        }
        // 补全冗余信息
        ZhaopinxinxiEntity job = zhaopinxinxiService.getDetail(entity.getZhaopinId());
        if (job != null) {
            entity.setZhiwei(StringUtils.isNotBlank(job.getZhiweiMingcheng()) ? job.getZhiweiMingcheng() : job.getZhiweiName());
            entity.setBumen(job.getBumen());
        }
        if (StringUtils.isBlank(entity.getStatus())) {
            entity.setStatus("已投递");
        }
        entity.setAddtime(new Date());
        zhaopinToudiService.insert(entity);
        return R.ok("投递成功");
    }

    /**
     * 管理端：查看所有投递
     */
    @GetMapping("/admin/list")
    public R adminList(javax.servlet.http.HttpServletRequest request) {
        Object roleObj = request.getSession().getAttribute("role");
        Object bumenObj = request.getSession().getAttribute("bumen");
        String role = roleObj == null ? "" : roleObj.toString();
        String bumen = bumenObj == null ? "" : bumenObj.toString();

        EntityWrapper<ZhaopinToudiEntity> ew = new EntityWrapper<>();
        if (!"管理员".equals(role) && bumen.length() > 0) {
            ew.eq("bumen", bumen);
        }
        List<ZhaopinToudiEntity> list = zhaopinToudiService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 管理端：删除投递
     */
    @DeleteMapping("/admin/delete/{id}")
    public R adminDelete(@PathVariable Long id, javax.servlet.http.HttpServletRequest request) {
        ZhaopinToudiEntity toudi = zhaopinToudiService.selectById(id);
        if (toudi == null) {
            return R.error("记录不存在");
        }
        if (!canOperateOnDept(request, toudi.getBumen())) {
            return R.error("无权操作其他部门的投递信息");
        }
        zhaopinToudiService.deleteById(id);
        return R.ok();
    }

    /**
     * 管理端：更新投递状态（通过 / 不通过）
     */
    @PostMapping("/admin/updateStatus")
    public R updateStatus(@RequestParam Long id, @RequestParam String status, javax.servlet.http.HttpServletRequest request) {
        ZhaopinToudiEntity entity = zhaopinToudiService.selectById(id);
        if (entity == null) {
            return R.error("记录不存在");
        }
        if (!canOperateOnDept(request, entity.getBumen())) {
            return R.error("无权操作其他部门的投递信息");
        }
        entity.setStatus(status);
        zhaopinToudiService.updateById(entity);
        return R.ok();
    }

    /**
     * 管理端：通过并生成员工
     */
    @PostMapping("/admin/approveAndCreateEmployee")
    public R approveAndCreateEmployee(@RequestParam Long id, javax.servlet.http.HttpServletRequest request) {
        ZhaopinToudiEntity toudi = zhaopinToudiService.selectById(id);
        if (toudi == null) {
            return R.error("记录不存在");
        }
        if (!canOperateOnDept(request, toudi.getBumen())) {
            return R.error("无权操作其他部门的投递信息");
        }

        // 如果已存在员工（按电话或姓名+电话判断），则只更新状态
        YuangongEntity<?> existed = yuangongService.selectOne(
                new EntityWrapper<YuangongEntity>().eq("lianxidianhua", toudi.getLianxidianhua()));
        if (existed != null) {
            toudi.setStatus("已入职");
            zhaopinToudiService.updateById(toudi);
            return R.ok("已存在相同电话的员工，仅更新投递状态为已入职");
        }

        // 新建员工，工号用當前時間戳，初始密碼 123456
        YuangongEntity<Object> emp = new YuangongEntity<>();
        emp.setId(new Date().getTime());
        emp.setYuangonggonghao(String.valueOf(emp.getId()));
        emp.setYuangongxingming(toudi.getXingming());
        emp.setMima("123456");
        emp.setBumen(toudi.getBumen());
        emp.setXingbie(toudi.getXingbie());
        emp.setLianxidianhua(toudi.getLianxidianhua());
        emp.setZhiwei(toudi.getZhiwei());
        emp.setAddtime(new Date());
        yuangongService.insert(emp);

        // 更新投递狀態
        toudi.setStatus("已入职");
        zhaopinToudiService.updateById(toudi);

        return R.ok("已通过并生成员工，默认密码：123456");
    }

    /**
     * 判断当前登录用户是否有权限操作某个部门的数据
     */
    private boolean canOperateOnDept(javax.servlet.http.HttpServletRequest request, String targetBumen) {
        Object roleObj = request.getSession().getAttribute("role");
        Object bumenObj = request.getSession().getAttribute("bumen");
        String role = roleObj == null ? "" : roleObj.toString();
        String bumen = bumenObj == null ? "" : bumenObj.toString();
        if ("管理员".equals(role)) {
            return true;
        }
        return targetBumen != null && targetBumen.equals(bumen);
    }
}

