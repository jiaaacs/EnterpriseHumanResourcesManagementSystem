package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

import cn.hutool.core.util.StrUtil;
import com.entity.LaodonghetongEntity;
import com.entity.LaodonghetongBiangengEntity;
import com.entity.YuangongEntity;
import com.service.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;

import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;

/**
 * 劳动合同管理
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
@RestController
@RequestMapping("/laodonghetong")
public class LaodonghetongController {
    @Autowired
    private LaodonghetongService laodonghetongService;

    @Autowired
    private LaodonghetongBiangengService laodonghetongBiangengService;

    @Autowired
    private YuangongService yuangongService;

    /**
     * 后端列表（合同信息列表）
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, LaodonghetongEntity laodonghetong,
                  HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<LaodonghetongEntity> ew = new EntityWrapper<LaodonghetongEntity>();

        // 权限控制：员工只能查看自己的合同信息
        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null) {
                ew.eq("yuangong_id", userId);
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的合同信息
            // 需要通过员工表关联查询
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (yuangongList.isEmpty()) {
                // 如果没有本部门员工，返回空结果
                ew.eq("id", -1); // 不存在的ID，确保查询结果为空
            } else {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            }
        }
        // 管理员可以查看全部，不需要额外过滤

        // 多条件查询
        // 按员工姓名查询（需要通过员工表关联）
        if (params.containsKey("xingming") && StringUtils.isNotBlank(params.get("xingming").toString())) {
            String xingming = params.get("xingming").toString().trim();
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().like("yuangongxingming", xingming)
            );
            if (yuangongList.isEmpty()) {
                ew.eq("id", -1); // 不存在的ID
            } else {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            }
        }

        // 按部门筛选（需要通过员工表关联）
        if (params.containsKey("bumen") && StringUtils.isNotBlank(params.get("bumen").toString())) {
            String bumenFilter = params.get("bumen").toString().trim();
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumenFilter)
            );
            if (yuangongList.isEmpty()) {
                ew.eq("id", -1); // 不存在的ID
            } else {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                // 如果已经有员工ID过滤条件，取交集
                if (ew.getSqlSegment() != null && ew.getSqlSegment().contains("yuangong_id")) {
                    // 需要处理交集逻辑，这里简化处理
                }
                ew.in("yuangong_id", yuangongIds);
            }
        }

        // 按合同类型筛选
        if (params.containsKey("hetongType") && StringUtils.isNotBlank(params.get("hetongType").toString())) {
            ew.eq("hetong_type", params.get("hetongType"));
        }

        // 按续签状态筛选
        if (params.containsKey("renewalStatus") && StringUtils.isNotBlank(params.get("renewalStatus").toString())) {
            ew.eq("renewal_status", params.get("renewalStatus"));
        }

        // 按合同生效时间范围查询
        if (params.containsKey("startDateStart") && StringUtils.isNotBlank(params.get("startDateStart").toString())) {
            ew.ge("start_date", params.get("startDateStart"));
        }
        if (params.containsKey("startDateEnd") && StringUtils.isNotBlank(params.get("startDateEnd").toString())) {
            ew.le("start_date", params.get("startDateEnd"));
        }

        // 按合同到期时间范围查询
        if (params.containsKey("endDateStart") && StringUtils.isNotBlank(params.get("endDateStart").toString())) {
            ew.ge("end_date", params.get("endDateStart"));
        }
        if (params.containsKey("endDateEnd") && StringUtils.isNotBlank(params.get("endDateEnd").toString())) {
            ew.le("end_date", params.get("endDateEnd"));
        }

        PageUtils page = laodonghetongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, laodonghetong), params), params));
        
        // 关联查询员工信息，添加员工姓名和部门
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            LaodonghetongEntity hetong = (LaodonghetongEntity) item;
            Map<String, Object> map = new HashMap<>();
            map.put("id", hetong.getId());
            map.put("yuangongId", hetong.getYuangongId());
            map.put("hetongType", hetong.getHetongType());
            map.put("hetongNum", hetong.getHetongNum());
            map.put("startDate", hetong.getStartDate());
            map.put("endDate", hetong.getEndDate());
            map.put("shiyongqi", hetong.getShiyongqi());
            map.put("hetongSalary", hetong.getHetongSalary());
            map.put("hetongFile", hetong.getHetongFile());
            map.put("renewalStatus", hetong.getRenewalStatus());
            map.put("warningStatus", hetong.getWarningStatus());
            map.put("creatorId", hetong.getCreatorId());
            map.put("createTime", hetong.getCreateTime());
            map.put("updateTime", hetong.getUpdateTime());
            
            // 关联查询员工信息
            if (hetong.getYuangongId() != null) {
                YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                if (yuangong != null) {
                    map.put("yuangongName", yuangong.getYuangongxingming());
                    map.put("yuangongGonghao", yuangong.getYuangonggonghao());
                    map.put("bumen", yuangong.getBumen());
                } else {
                    map.put("yuangongName", "");
                    map.put("yuangongGonghao", "");
                    map.put("bumen", "");
                }
            } else {
                map.put("yuangongName", "");
                map.put("yuangongGonghao", "");
                map.put("bumen", "");
            }
            
            resultList.add(map);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("list", resultList);
        result.put("total", page.getTotal());
        result.put("page", page.getCurrPage());
        result.put("limit", page.getPageSize());
        
        return R.ok().put("data", result);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(LaodonghetongEntity laodonghetong, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LaodonghetongEntity> ew = new EntityWrapper<LaodonghetongEntity>();
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (!yuangongList.isEmpty()) {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            } else {
                ew.eq("id", -1);
            }
        }
        
        ew.allEq(MPUtil.allEQMapPre(laodonghetong, "laodonghetong"));
        List<LaodonghetongEntity> list = laodonghetongService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(LaodonghetongEntity laodonghetong){
        EntityWrapper<LaodonghetongEntity> ew = new EntityWrapper<LaodonghetongEntity>();
        ew.allEq(MPUtil.allEQMapPre(laodonghetong, "laodonghetong"));
        LaodonghetongEntity laodonghetongEntity = laodonghetongService.selectOne(ew);
        return R.ok("查询劳动合同成功").put("data", laodonghetongEntity);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request){
        LaodonghetongEntity laodonghetong = laodonghetongService.selectById(id);
        if (laodonghetong == null) {
            return R.error("合同信息不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if ("yuangong".equals(tableName) && userId != null) {
            if (!userId.equals(laodonghetong.getYuangongId())) {
                return R.error("无权查看其他员工的合同信息");
            }
        } else if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权查看合同信息");
            }
            YuangongEntity yuangong = yuangongService.selectById(laodonghetong.getYuangongId());
            if (yuangong == null || StringUtils.isBlank(yuangong.getBumen())) {
                return R.error("员工信息缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = yuangong.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权查看其他部门（" + recordBumen + "）的合同信息，您只能查看本部门（" + userBumen + "）的合同信息");
            }
        }

        // 关联查询员工信息
        Map<String, Object> result = new HashMap<>();
        result.put("laodonghetong", laodonghetong);
        
        if (laodonghetong.getYuangongId() != null) {
            YuangongEntity yuangong = yuangongService.selectById(laodonghetong.getYuangongId());
            if (yuangong != null) {
                result.put("yuangongName", yuangong.getYuangongxingming());
                result.put("yuangongGonghao", yuangong.getYuangonggonghao());
                result.put("bumen", yuangong.getBumen());
            }
        }

        // 查询关联的变更记录
        List<LaodonghetongBiangengEntity> biangengList = laodonghetongBiangengService.selectList(
                new EntityWrapper<LaodonghetongBiangengEntity>().eq("hetong_id", id).orderBy("biangeng_date", false)
        );
        result.put("biangengList", biangengList);

        return R.ok().put("data", result);
    }

    /**
     * 后端保存（新增合同）
     */
    @RequestMapping("/save")
    @Transactional
    public R save(@RequestBody LaodonghetongEntity laodonghetong, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String bumen = (String) request.getSession().getAttribute("bumen");

        // 只有管理员和普通管理员可以新增合同
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权新增合同信息");
        }

        // 数据校验
        if (laodonghetong.getYuangongId() == null) {
            return R.error("员工ID不能为空");
        }
        if (StrUtil.isBlank(laodonghetong.getHetongType())) {
            return R.error("合同类型不能为空");
        }
        if (StrUtil.isBlank(laodonghetong.getHetongNum())) {
            return R.error("合同编号不能为空");
        }
        if (laodonghetong.getStartDate() == null) {
            return R.error("合同生效日期不能为空");
        }
        if (laodonghetong.getHetongSalary() == null) {
            return R.error("合同约定薪资不能为空");
        }

        // 检查合同编号是否重复
        LaodonghetongEntity existHetong = laodonghetongService.selectOne(
                new EntityWrapper<LaodonghetongEntity>().eq("hetong_num", laodonghetong.getHetongNum())
        );
        if (existHetong != null) {
            return R.error("合同编号已存在");
        }

        // 普通管理员只能为本部门员工新增合同
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权新增合同");
            }
            YuangongEntity yuangong = yuangongService.selectById(laodonghetong.getYuangongId());
            if (yuangong == null) {
                return R.error("员工信息不存在");
            }
            if (StringUtils.isBlank(yuangong.getBumen())) {
                return R.error("员工信息缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = yuangong.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权为其他部门（" + recordBumen + "）的员工新增合同，您只能为本部门（" + userBumen + "）的员工新增合同");
            }
        }

        // 设置默认值
        if (StrUtil.isBlank(laodonghetong.getRenewalStatus())) {
            laodonghetong.setRenewalStatus("未续签");
        }
        if (laodonghetong.getWarningStatus() == null) {
            laodonghetong.setWarningStatus(0);
        }
        if (laodonghetong.getShiyongqi() == null) {
            laodonghetong.setShiyongqi(0);
        }
        laodonghetong.setCreatorId(userId);
        laodonghetong.setCreateTime(new Date());
        laodonghetong.setUpdateTime(new Date());

        laodonghetongService.insert(laodonghetong);

        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody LaodonghetongEntity laodonghetong, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        // 权限检查
        LaodonghetongEntity old = laodonghetongService.selectById(laodonghetong.getId());
        if (old == null) {
            return R.error("合同信息不存在");
        }

        // 普通管理员只能修改本部门的合同信息（严格检查）
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权修改合同信息");
            }
            YuangongEntity yuangong = yuangongService.selectById(old.getYuangongId());
            if (yuangong == null || StringUtils.isBlank(yuangong.getBumen())) {
                return R.error("员工信息缺少部门信息，无法修改");
            }
            String userBumen = bumen.trim();
            String recordBumen = yuangong.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权修改其他部门（" + recordBumen + "）的合同信息，您只能修改本部门（" + userBumen + "）的合同信息");
            }
        }
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权修改合同信息");
        }

        // 如果合同编号有变更，检查是否重复
        if (!old.getHetongNum().equals(laodonghetong.getHetongNum())) {
            LaodonghetongEntity existHetong = laodonghetongService.selectOne(
                    new EntityWrapper<LaodonghetongEntity>().eq("hetong_num", laodonghetong.getHetongNum())
            );
            if (existHetong != null) {
                return R.error("合同编号已存在");
            }
        }

        laodonghetong.setUpdateTime(new Date());
        laodonghetongService.updateById(laodonghetong);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权删除合同信息");
        }

        // 普通管理员只能删除本部门的合同
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权删除合同信息");
            }
            for (Long id : ids) {
                LaodonghetongEntity hetong = laodonghetongService.selectById(id);
                if (hetong != null) {
                    YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                    if (yuangong != null && StringUtils.isNotBlank(yuangong.getBumen())) {
                        String userBumen = bumen.trim();
                        String recordBumen = yuangong.getBumen().trim();
                        if (!userBumen.equals(recordBumen)) {
                            return R.error("无权删除其他部门（" + recordBumen + "）的合同信息，您只能删除本部门（" + userBumen + "）的合同信息");
                        }
                    }
                }
            }
        }

        laodonghetongService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 设置预警状态
     */
    @RequestMapping("/setWarning/{id}")
    @Transactional
    public R setWarning(@PathVariable("id") Long id, @RequestParam Integer warningStatus, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权设置预警状态");
        }

        LaodonghetongEntity laodonghetong = laodonghetongService.selectById(id);
        if (laodonghetong == null) {
            return R.error("合同信息不存在");
        }

        // 普通管理员只能设置本部门合同的预警状态
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权设置预警状态");
            }
            YuangongEntity yuangong = yuangongService.selectById(laodonghetong.getYuangongId());
            if (yuangong == null || StringUtils.isBlank(yuangong.getBumen())) {
                return R.error("员工信息缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = yuangong.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权设置其他部门（" + recordBumen + "）合同的预警状态，您只能设置本部门（" + userBumen + "）合同的预警状态");
            }
        }

        laodonghetong.setWarningStatus(warningStatus);
        laodonghetong.setUpdateTime(new Date());
        laodonghetongService.updateById(laodonghetong);

        return R.ok("预警状态已更新");
    }

    /**
     * ========== 合同变更管理 ==========
     */

    /**
     * 合同变更列表
     */
    @RequestMapping("/biangeng/page")
    public R biangengPage(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LaodonghetongBiangengEntity> ew = new EntityWrapper<LaodonghetongBiangengEntity>();

        // 权限控制：员工只能查看自己合同的变更记录
        if ("yuangong".equals(tableName) && userId != null) {
            // 先查询该员工的合同ID列表
            List<LaodonghetongEntity> hetongList = laodonghetongService.selectList(
                    new EntityWrapper<LaodonghetongEntity>().eq("yuangong_id", userId)
            );
            if (hetongList.isEmpty()) {
                ew.eq("id", -1); // 不存在的ID
            } else {
                List<Long> hetongIds = new ArrayList<>();
                for (LaodonghetongEntity h : hetongList) {
                    hetongIds.add(h.getId());
                }
                ew.in("hetong_id", hetongIds);
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门员工合同的变更记录
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (yuangongList.isEmpty()) {
                ew.eq("id", -1);
            } else {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                List<LaodonghetongEntity> hetongList = laodonghetongService.selectList(
                        new EntityWrapper<LaodonghetongEntity>().in("yuangong_id", yuangongIds)
                );
                if (hetongList.isEmpty()) {
                    ew.eq("id", -1);
                } else {
                    List<Long> hetongIds = new ArrayList<>();
                    for (LaodonghetongEntity h : hetongList) {
                        hetongIds.add(h.getId());
                    }
                    ew.in("hetong_id", hetongIds);
                }
            }
        }

        // 按变更类型筛选
        if (params.containsKey("biangengType") && StringUtils.isNotBlank(params.get("biangengType").toString())) {
            ew.eq("biangeng_type", params.get("biangengType"));
        }

        // 按变更日期范围查询
        if (params.containsKey("biangengDateStart") && StringUtils.isNotBlank(params.get("biangengDateStart").toString())) {
            ew.ge("biangeng_date", params.get("biangengDateStart"));
        }
        if (params.containsKey("biangengDateEnd") && StringUtils.isNotBlank(params.get("biangengDateEnd").toString())) {
            ew.le("biangeng_date", params.get("biangengDateEnd"));
        }

        PageUtils page = laodonghetongBiangengService.queryPage(params, MPUtil.sort(MPUtil.between(ew, params), params));
        
        // 关联查询合同信息和员工信息
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            LaodonghetongBiangengEntity biangeng = (LaodonghetongBiangengEntity) item;
            Map<String, Object> map = new HashMap<>();
            map.put("id", biangeng.getId());
            map.put("hetongId", biangeng.getHetongId());
            map.put("biangengType", biangeng.getBiangengType());
            map.put("biangengReason", biangeng.getBiangengReason());
            map.put("biangengDate", biangeng.getBiangengDate());
            map.put("biangengContent", biangeng.getBiangengContent());
            map.put("creatorId", biangeng.getCreatorId());
            map.put("createTime", biangeng.getCreateTime());
            
            // 关联查询合同信息
            if (biangeng.getHetongId() != null) {
                LaodonghetongEntity hetong = laodonghetongService.selectById(biangeng.getHetongId());
                if (hetong != null) {
                    map.put("hetongNum", hetong.getHetongNum());
                    map.put("hetongType", hetong.getHetongType());
                    // 关联查询员工信息
                    if (hetong.getYuangongId() != null) {
                        YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                        if (yuangong != null) {
                            map.put("yuangongName", yuangong.getYuangongxingming());
                            map.put("yuangongGonghao", yuangong.getYuangonggonghao());
                            map.put("bumen", yuangong.getBumen());
                        }
                    }
                }
            }
            
            resultList.add(map);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("list", resultList);
        result.put("total", page.getTotal());
        result.put("page", page.getCurrPage());
        result.put("limit", page.getPageSize());
        
        return R.ok().put("data", result);
    }

    /**
     * 合同变更详情
     */
    @RequestMapping("/biangeng/info/{id}")
    public R biangengInfo(@PathVariable("id") Long id, HttpServletRequest request){
        LaodonghetongBiangengEntity biangeng = laodonghetongBiangengService.selectById(id);
        if (biangeng == null) {
            return R.error("变更记录不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if (biangeng.getHetongId() != null) {
            LaodonghetongEntity hetong = laodonghetongService.selectById(biangeng.getHetongId());
            if (hetong != null) {
                if ("yuangong".equals(tableName) && userId != null) {
                    if (!userId.equals(hetong.getYuangongId())) {
                        return R.error("无权查看其他员工的变更记录");
                    }
                } else if ("普管".equals(role)) {
                    if (StringUtils.isBlank(bumen)) {
                        return R.error("无法获取部门信息，无权查看变更记录");
                    }
                    YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                    if (yuangong == null || StringUtils.isBlank(yuangong.getBumen())) {
                        return R.error("员工信息缺少部门信息");
                    }
                    String userBumen = bumen.trim();
                    String recordBumen = yuangong.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权查看其他部门（" + recordBumen + "）的变更记录，您只能查看本部门（" + userBumen + "）的变更记录");
                    }
                }
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("biangeng", biangeng);
        
        if (biangeng.getHetongId() != null) {
            LaodonghetongEntity hetong = laodonghetongService.selectById(biangeng.getHetongId());
            if (hetong != null) {
                result.put("hetong", hetong);
                if (hetong.getYuangongId() != null) {
                    YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                    if (yuangong != null) {
                        result.put("yuangongName", yuangong.getYuangongxingming());
                        result.put("yuangongGonghao", yuangong.getYuangonggonghao());
                        result.put("bumen", yuangong.getBumen());
                    }
                }
            }
        }

        return R.ok().put("data", result);
    }

    /**
     * 新增合同变更
     */
    @RequestMapping("/biangeng/save")
    @Transactional
    public R biangengSave(@RequestBody LaodonghetongBiangengEntity biangeng, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String bumen = (String) request.getSession().getAttribute("bumen");

        // 只有管理员和普通管理员可以新增变更
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权新增合同变更");
        }

        // 数据校验
        if (biangeng.getHetongId() == null) {
            return R.error("合同ID不能为空");
        }
        if (StrUtil.isBlank(biangeng.getBiangengType())) {
            return R.error("变更类型不能为空");
        }
        if (biangeng.getBiangengDate() == null) {
            return R.error("变更日期不能为空");
        }

        // 检查合同是否存在
        LaodonghetongEntity hetong = laodonghetongService.selectById(biangeng.getHetongId());
        if (hetong == null) {
            return R.error("合同信息不存在");
        }

        // 普通管理员只能为本部门员工的合同新增变更
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权新增变更");
            }
            YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
            if (yuangong == null || StringUtils.isBlank(yuangong.getBumen())) {
                return R.error("员工信息缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = yuangong.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权为其他部门（" + recordBumen + "）员工的合同新增变更，您只能为本部门（" + userBumen + "）员工的合同新增变更");
            }
        }

        // 如果是续签，更新合同的续签状态
        if ("续签".equals(biangeng.getBiangengType())) {
            hetong.setRenewalStatus("已续签");
            hetong.setUpdateTime(new Date());
            laodonghetongService.updateById(hetong);
        } else if ("终止".equals(biangeng.getBiangengType())) {
            hetong.setRenewalStatus("到期终止");
            hetong.setUpdateTime(new Date());
            laodonghetongService.updateById(hetong);
        }

        biangeng.setCreatorId(userId);
        biangeng.setCreateTime(new Date());
        laodonghetongBiangengService.insert(biangeng);

        return R.ok();
    }

    /**
     * 删除合同变更
     */
    @RequestMapping("/biangeng/delete")
    public R biangengDelete(@RequestBody Long[] ids, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权删除合同变更");
        }

        // 普通管理员只能删除本部门员工合同的变更记录
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权删除变更记录");
            }
            for (Long id : ids) {
                LaodonghetongBiangengEntity biangeng = laodonghetongBiangengService.selectById(id);
                if (biangeng != null && biangeng.getHetongId() != null) {
                    LaodonghetongEntity hetong = laodonghetongService.selectById(biangeng.getHetongId());
                    if (hetong != null) {
                        YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                        if (yuangong != null && StringUtils.isNotBlank(yuangong.getBumen())) {
                            String userBumen = bumen.trim();
                            String recordBumen = yuangong.getBumen().trim();
                            if (!userBumen.equals(recordBumen)) {
                                return R.error("无权删除其他部门（" + recordBumen + "）的变更记录，您只能删除本部门（" + userBumen + "）的变更记录");
                            }
                        }
                    }
                }
            }
        }

        laodonghetongBiangengService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * ========== 合同统计分析 ==========
     */

    /**
     * 合同数量统计（按部门、按月份）
     */
    @RequestMapping("/statistics/count")
    public R statisticsCount(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 时间范围筛选
        Date startDate = null;
        Date endDate = null;
        if (params.containsKey("startDate") && StringUtils.isNotBlank(params.get("startDate").toString())) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                startDate = sdf.parse(params.get("startDate").toString());
            } catch (Exception e) {
                // 忽略解析错误
            }
        }
        if (params.containsKey("endDate") && StringUtils.isNotBlank(params.get("endDate").toString())) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                endDate = sdf.parse(params.get("endDate").toString());
            } catch (Exception e) {
                // 忽略解析错误
            }
        }

        EntityWrapper<LaodonghetongEntity> ew = new EntityWrapper<LaodonghetongEntity>();
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (!yuangongList.isEmpty()) {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            } else {
                ew.eq("id", -1);
            }
        }

        // 时间范围筛选
        if (startDate != null) {
            ew.ge("create_time", startDate);
        }
        if (endDate != null) {
            ew.le("create_time", endDate);
        }

        List<LaodonghetongEntity> allList = laodonghetongService.selectList(ew);

        // 按部门统计
        Map<String, Integer> bumenCountMap = new HashMap<>();
        // 按月份统计
        Map<String, Integer> monthCountMap = new HashMap<>();
        SimpleDateFormat monthFormat = new SimpleDateFormat("yyyy-MM");

        for (LaodonghetongEntity hetong : allList) {
            // 按部门统计
            if (hetong.getYuangongId() != null) {
                YuangongEntity yuangong = yuangongService.selectById(hetong.getYuangongId());
                if (yuangong != null && StringUtils.isNotBlank(yuangong.getBumen())) {
                    String bumenName = yuangong.getBumen();
                    bumenCountMap.put(bumenName, bumenCountMap.getOrDefault(bumenName, 0) + 1);
                }
            }

            // 按月份统计
            if (hetong.getCreateTime() != null) {
                String month = monthFormat.format(hetong.getCreateTime());
                monthCountMap.put(month, monthCountMap.getOrDefault(month, 0) + 1);
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("bumenCount", bumenCountMap);
        result.put("monthCount", monthCountMap);
        result.put("totalCount", allList.size());

        return R.ok().put("data", result);
    }

    /**
     * 状态统计（续签状态、到期预警状态）
     */
    @RequestMapping("/statistics/status")
    public R statisticsStatus(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 时间范围筛选
        Date startDate = null;
        Date endDate = null;
        if (params.containsKey("startDate") && StringUtils.isNotBlank(params.get("startDate").toString())) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                startDate = sdf.parse(params.get("startDate").toString());
            } catch (Exception e) {
                // 忽略解析错误
            }
        }
        if (params.containsKey("endDate") && StringUtils.isNotBlank(params.get("endDate").toString())) {
            try {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                endDate = sdf.parse(params.get("endDate").toString());
            } catch (Exception e) {
                // 忽略解析错误
            }
        }

        EntityWrapper<LaodonghetongEntity> ew = new EntityWrapper<LaodonghetongEntity>();
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (!yuangongList.isEmpty()) {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            } else {
                ew.eq("id", -1);
            }
        }

        // 时间范围筛选
        if (startDate != null) {
            ew.ge("create_time", startDate);
        }
        if (endDate != null) {
            ew.le("create_time", endDate);
        }

        List<LaodonghetongEntity> allList = laodonghetongService.selectList(ew);

        // 按续签状态统计
        Map<String, Integer> renewalStatusMap = new HashMap<>();
        renewalStatusMap.put("未续签", 0);
        renewalStatusMap.put("已续签", 0);
        renewalStatusMap.put("到期终止", 0);

        // 按到期预警状态统计
        Map<String, Integer> warningStatusMap = new HashMap<>();
        warningStatusMap.put("未预警", 0);
        warningStatusMap.put("已预警", 0);

        for (LaodonghetongEntity hetong : allList) {
            // 续签状态统计
            String renewalStatus = hetong.getRenewalStatus();
            if (StringUtils.isNotBlank(renewalStatus)) {
                renewalStatusMap.put(renewalStatus, renewalStatusMap.getOrDefault(renewalStatus, 0) + 1);
            } else {
                renewalStatusMap.put("未续签", renewalStatusMap.get("未续签") + 1);
            }

            // 预警状态统计
            if (hetong.getWarningStatus() != null && hetong.getWarningStatus() == 1) {
                warningStatusMap.put("已预警", warningStatusMap.get("已预警") + 1);
            } else {
                warningStatusMap.put("未预警", warningStatusMap.get("未预警") + 1);
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("renewalStatus", renewalStatusMap);
        result.put("warningStatus", warningStatusMap);
        result.put("totalCount", allList.size());

        return R.ok().put("data", result);
    }

    /**
     * 综合统计分析（用于图表展示）
     */
    @RequestMapping("/statistics/chart")
    public R statisticsChart(@RequestParam Map<String, Object> params, HttpServletRequest request){
        // 获取数量统计
        R countResult = statisticsCount(params, request);
        Map<String, Object> countData = (Map<String, Object>) countResult.get("data");

        // 获取状态统计
        R statusResult = statisticsStatus(params, request);
        Map<String, Object> statusData = (Map<String, Object>) statusResult.get("data");

        Map<String, Object> result = new HashMap<>();
        result.put("count", countData);
        result.put("status", statusData);

        return R.ok().put("data", result);
    }
}

