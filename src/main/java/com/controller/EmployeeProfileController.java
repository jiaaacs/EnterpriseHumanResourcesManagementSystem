package com.controller;

import java.util.*;

import javax.servlet.http.HttpServletRequest;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.entity.EmployeeProfileEntity;
import com.entity.YuangongEntity;
import com.entity.view.EmployeeProfileView;
import com.service.EmployeeProfileService;
import com.service.YuangongService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;

/**
 * 员工画像
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-20
 */
@RestController
@RequestMapping("/employeeprofile")
public class EmployeeProfileController {
    @Autowired
    private EmployeeProfileService employeeProfileService;
    
    @Autowired
    private YuangongService yuangongService;
    
    /**
     * 后端列表
     */
    @RequestMapping("/page")
    @SuppressWarnings("unchecked")
    public R page(@RequestParam Map<String, Object> params, EmployeeProfileEntity employeeProfile,
                  HttpServletRequest request){
        EntityWrapper<EmployeeProfileEntity> ew = new EntityWrapper<EmployeeProfileEntity>();
        
        // 处理员工姓名搜索
        if (params.containsKey("yuangongxingming") && StringUtils.isNotBlank(params.get("yuangongxingming").toString())) {
            String yuangongxingming = params.get("yuangongxingming").toString();
            // 先根据员工姓名查找员工ID列表
            EntityWrapper<YuangongEntity> yuangongEw = new EntityWrapper<YuangongEntity>();
            yuangongEw.like("yuangongxingming", yuangongxingming);
            List<YuangongEntity> yuangongList = yuangongService.selectList(yuangongEw);
            if (yuangongList != null && !yuangongList.isEmpty()) {
                List<Long> yuangongIds = new ArrayList<>();
                for (YuangongEntity y : yuangongList) {
                    yuangongIds.add(y.getId());
                }
                ew.in("yuangong_id", yuangongIds);
            } else {
                // 如果没有找到匹配的员工，返回空结果
                ew.eq("yuangong_id", -1); // 使用一个不存在的ID来确保返回空结果
            }
        }
        
        PageUtils page = employeeProfileService.queryPage(params, 
            (com.baomidou.mybatisplus.mapper.Wrapper<EmployeeProfileEntity>) MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, employeeProfile), params), params));
        return R.ok().put("data", page);
    }
    
    /**
     * 列表
     */
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, EmployeeProfileEntity employeeProfile,
                  HttpServletRequest request){
        EntityWrapper<EmployeeProfileEntity> ew = new EntityWrapper<EmployeeProfileEntity>();
        if (employeeProfile != null) {
            if (StringUtils.isNotBlank(employeeProfile.getGroupTag())) {
                ew.like("group_tag", employeeProfile.getGroupTag());
            }
            if (employeeProfile.getYuangongId() != null) {
                ew.eq("yuangong_id", employeeProfile.getYuangongId());
            }
        }
        List<EmployeeProfileEntity> list = employeeProfileService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(EmployeeProfileEntity employeeProfile){
        EntityWrapper<EmployeeProfileEntity> ew = new EntityWrapper<EmployeeProfileEntity>();
        if (employeeProfile != null) {
            if (employeeProfile.getId() != null) {
                ew.eq("id", employeeProfile.getId());
            }
        }
        List<EmployeeProfileEntity> list = employeeProfileService.selectList(ew);
        if (list != null && !list.isEmpty()) {
            return R.ok("查询员工画像成功").put("data", list.get(0));
        }
        return R.error("未找到员工画像");
    }
    
    /**
     * 详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") String id){
        EmployeeProfileEntity employeeProfile = employeeProfileService.selectById(id);
        return R.ok().put("data", employeeProfile);
    }
    
    /**
     * 获取员工画像详情（包含员工基本信息）
     */
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        Map<String, Object> detail = employeeProfileService.getProfileDetail(id);
        if (detail == null) {
            return R.error("员工画像不存在");
        }
        return R.ok().put("data", detail);
    }
    
    /**
     * 根据标签筛选员工
     */
    @RequestMapping("/filterByTag")
    public R filterByTag(@RequestParam String tag){
        if (StringUtils.isBlank(tag)) {
            return R.error("标签不能为空");
        }
        List<EmployeeProfileEntity> list = employeeProfileService.selectByTag(tag);
        return R.ok().put("data", list);
    }
    
    /**
     * 获取部门人才分布热力图数据
     */
    @RequestMapping("/departmentHeatmap")
    public R getDepartmentHeatmap(){
        Map<String, Object> data = employeeProfileService.getDepartmentHeatmapData();
        return R.ok().put("data", data);
    }
    
    /**
     * 获取群体标签分布统计数据
     */
    @RequestMapping("/tagDistribution")
    public R getTagDistribution(){
        Map<String, Integer> data = employeeProfileService.getTagDistribution();
        return R.ok().put("data", data);
    }
    
    /**
     * 触发模型训练（手动触发）
     */
    @RequestMapping("/train")
    public R trainModel(){
        boolean success = employeeProfileService.trainModel();
        if (success) {
            return R.ok("模型训练成功");
        } else {
            return R.error("模型训练失败，请查看日志");
        }
    }
    
    /**
     * 更新所有员工画像
     */
    @RequestMapping("/updateAll")
    public R updateAllProfiles(){
        boolean success = employeeProfileService.updateAllProfiles();
        if (success) {
            return R.ok("员工画像更新成功");
        } else {
            return R.error("员工画像更新失败，请查看日志");
        }
    }
    
    /**
     * 更新单个员工画像
     */
    @RequestMapping("/update/{yuangongId}")
    public R updateProfile(@PathVariable("yuangongId") Long yuangongId){
        boolean success = employeeProfileService.updateProfile(yuangongId);
        if (success) {
            return R.ok("员工画像更新成功");
        } else {
            return R.error("员工画像更新失败，请查看日志");
        }
    }
    
    /**
     * 保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody EmployeeProfileEntity employeeProfile){
        employeeProfileService.insert(employeeProfile);
        return R.ok();
    }
    
    /**
     * 修改
     */
    @RequestMapping("/update")
    public R update(@RequestBody EmployeeProfileEntity employeeProfile){
        employeeProfileService.updateById(employeeProfile);
        return R.ok();
    }
    
    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        employeeProfileService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}

