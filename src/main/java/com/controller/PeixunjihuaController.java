package com.controller;

import com.annotation.IgnoreAuth;
import com.entity.PeixunjihuaEntity;
import com.service.PeixunjihuaService;
import com.utils.R;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

/**
 * 培训计划
 */
@RestController
@RequestMapping("/api/peixun")
public class PeixunjihuaController {

    @Autowired
    private PeixunjihuaService peixunjihuaService;

    /**
     * 前台 / 员工：查看全部培训计划
     */
    @GetMapping("/list")
    @IgnoreAuth
    public R list() {
        List<PeixunjihuaEntity> list = peixunjihuaService.getAll();
        autoUpdateStatus(list);
        return R.ok().put("data", list);
    }

    /**
     * 管理端：查看全部培训计划
     */
    @GetMapping("/admin/list")
    public R adminList() {
        List<PeixunjihuaEntity> list = peixunjihuaService.getAll();
        autoUpdateStatus(list);
        return R.ok().put("data", list);
    }

    /**
     * 管理端：新增培训计划（管理员 / 普管）
     */
    @PostMapping("/admin/add")
    public R add(@RequestBody PeixunjihuaEntity entity, HttpServletRequest request) {
        if (!canManage(request)) {
            return R.error("无权发布培训信息");
        }
        peixunjihuaService.insert(entity);
        return R.ok();
    }

    /**
     * 管理端：更新培训计划
     */
    @PutMapping("/admin/update")
    public R update(@RequestBody PeixunjihuaEntity entity, HttpServletRequest request) {
        if (!canManage(request)) {
            return R.error("无权修改培训信息");
        }
        peixunjihuaService.updateById(entity);
        return R.ok();
    }

    /**
     * 管理端：删除培训计划
     */
    @DeleteMapping("/admin/delete/{id}")
    public R delete(@PathVariable Long id, HttpServletRequest request) {
        if (!canManage(request)) {
            return R.error("无权删除培训信息");
        }
        peixunjihuaService.deleteById(id);
        return R.ok();
    }

    private boolean canManage(HttpServletRequest request) {
        Object roleObj = request.getSession().getAttribute("role");
        if (roleObj == null) {
            return false;
        }
        String role = roleObj.toString();
        // 管理员 和 普管 都可以管理培训计划
        return "管理员".equals(role) || "普管".equals(role);
    }

    /**
     * 根据当前时间、开始时间和时长，自动更新培训状态：
     *  - 当前时间 < 开始时间         => 未开始
     *  - 开始 <= 当前时间 < 结束时间  => 进行中
     *  - 当前时间 >= 结束时间        => 已完成
     */
    private void autoUpdateStatus(List<PeixunjihuaEntity> list) {
        if (list == null || list.isEmpty()) {
            return;
        }
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        Date now = new Date();
        List<PeixunjihuaEntity> needUpdate = new ArrayList<>();

        for (PeixunjihuaEntity e : list) {
            if (e == null) continue;
            String startStr = e.getPeixunTime();
            if (startStr == null || startStr.trim().isEmpty()) {
                continue;
            }
            try {
                Date start = sdf.parse(startStr.trim());
                // 解析时长
                long durationMillis = parseDurationToMillis(e.getPeixunDuration());
                Date end = new Date(start.getTime() + durationMillis);

                String newStatus;
                if (now.before(start)) {
                    newStatus = "未开始";
                } else if (!now.before(start) && now.before(end)) {
                    newStatus = "进行中";
                } else {
                    newStatus = "已完成";
                }

                if (newStatus != null && !newStatus.equals(e.getPeixunStatus())) {
                    e.setPeixunStatus(newStatus);
                    needUpdate.add(e);
                }
            } catch (ParseException ex) {
                // 时间解析失败则忽略该条，避免影响整体
            }
        }

        if (!needUpdate.isEmpty()) {
            for (PeixunjihuaEntity e : needUpdate) {
                peixunjihuaService.updateById(e);
            }
        }
    }

    /**
     * 将「2天」「3小时」「1天4小时」这类时长字符串转换为毫秒数
     */
    private long parseDurationToMillis(String durationStr) {
        if (durationStr == null || durationStr.trim().isEmpty()) {
            // 默认 0 时长：视为瞬时培训
            return 0L;
        }
        durationStr = durationStr.trim();
        long hours = 0;
        long days = 0;

        try {
            // 简单解析中文“天”“小时”
            int dayIdx = durationStr.indexOf("天");
            if (dayIdx > 0) {
                String dStr = durationStr.substring(0, dayIdx).trim();
                days = Long.parseLong(dStr);
                durationStr = durationStr.substring(dayIdx + 1);
            }
            int hourIdx = durationStr.indexOf("小时");
            if (hourIdx > 0) {
                String hStr = durationStr.substring(0, hourIdx).trim();
                hours = Long.parseLong(hStr);
            } else if (hourIdx == -1 && dayIdx == -1) {
                // 纯数字，按小时处理
                hours = Long.parseLong(durationStr);
            }
        } catch (Exception ignored) {
        }

        long totalHours = days * 24 + hours;
        return totalHours * 60 * 60 * 1000L;
    }
}


