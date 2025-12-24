package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import com.entity.TuixiuxinxiEntity;
import com.entity.TuixiuShenpiEntity;
import com.entity.TuixiuDaiyuEntity;
import com.entity.TuixiuYujingEntity;
import com.entity.YuangongEntity;
import com.service.*;
import com.utils.ValidatorUtils;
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
import com.annotation.IgnoreAuth;

import com.entity.view.TuixiuxinxiView;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.CommonUtil;

/**
 * 退休信息
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
@RestController
@RequestMapping("/tuixiuxinxi")
public class TuixiuxinxiController {
    @Autowired
    private TuixiuxinxiService tuixiuxinxiService;

    @Autowired
    private TuixiuShenpiService tuixiuShenpiService;

    @Autowired
    private TuixiuDaiyuService tuixiuDaiyuService;

    @Autowired
    private TuixiuYujingService tuixiuYujingService;

    @Autowired
    private YuangongService yuangongService;

    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, TuixiuxinxiEntity tuixiuxinxi,
                  HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<TuixiuxinxiEntity> ew = new EntityWrapper<TuixiuxinxiEntity>();

        // 权限控制：员工只能查看自己的退休信息
        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null) {
                ew.eq("yuangonggonghao", yuangong.getYuangonggonghao());
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的退休信息
            ew.eq("bumen", bumen);
        }
        // 高级管理员（管理员）可以查看全部，不需要额外过滤

        PageUtils page = tuixiuxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, tuixiuxinxi), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(TuixiuxinxiEntity tuixiuxinxi, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<TuixiuxinxiEntity> ew = new EntityWrapper<TuixiuxinxiEntity>();
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null) {
                ew.eq("yuangonggonghao", yuangong.getYuangonggonghao());
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的退休信息
            ew.eq("bumen", bumen);
        }
        // 管理员可以查看全部，不需要额外过滤
        
        ew.allEq(MPUtil.allEQMapPre(tuixiuxinxi, "tuixiuxinxi"));
        return R.ok().put("data", tuixiuxinxiService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(TuixiuxinxiEntity tuixiuxinxi){
        EntityWrapper<TuixiuxinxiEntity> ew = new EntityWrapper<TuixiuxinxiEntity>();
        ew.allEq(MPUtil.allEQMapPre(tuixiuxinxi, "tuixiuxinxi"));
        TuixiuxinxiView tuixiuxinxiView = tuixiuxinxiService.selectView(ew);
        return R.ok("查询退休信息成功").put("data", tuixiuxinxiView);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request){
        TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(id);
        if (tuixiuxinxi == null) {
            return R.error("退休信息不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null && !yuangong.getYuangonggonghao().equals(tuixiuxinxi.getYuangonggonghao())) {
                return R.error("无权查看其他员工的退休信息");
            }
        } else if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权查看退休信息");
            }
            if (StringUtils.isBlank(tuixiuxinxi.getBumen())) {
                return R.error("退休信息缺少部门信息");
            }
            // 去除空格后比较
            String userBumen = bumen.trim();
            String recordBumen = tuixiuxinxi.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权查看其他部门（" + recordBumen + "）的退休信息，您只能查看本部门（" + userBumen + "）的退休信息");
            }
        }

        // 获取关联的审批记录
        List<TuixiuShenpiEntity> shenpiList = tuixiuShenpiService.selectList(
                new EntityWrapper<TuixiuShenpiEntity>().eq("tuixiu_id", id).orderBy("shenpi_time", false)
        );

        // 获取待遇信息
        TuixiuDaiyuEntity daiyu = tuixiuDaiyuService.selectOne(
                new EntityWrapper<TuixiuDaiyuEntity>().eq("tuixiu_id", id)
        );

        Map<String, Object> result = new java.util.HashMap<>();
        result.put("tuixiuxinxi", tuixiuxinxi);
        result.put("shenpiList", shenpiList);
        result.put("daiyu", daiyu);

        return R.ok().put("data", result);
    }

    /**
     * 后端保存（手动录入退休信息，仅高级管理员）
     */
    @RequestMapping("/save")
    @Transactional
    public R save(@RequestBody TuixiuxinxiEntity tuixiuxinxi, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        if (!"管理员".equals(role)) {
            return R.error("只有高级管理员可以手动录入退休信息");
        }

        // 数据校验
        if (tuixiuxinxi.getYuangongId() == null) {
            return R.error("请选择员工");
        }
        if (StrUtil.isBlank(tuixiuxinxi.getRetirementType())) {
            return R.error("退休类型不能为空");
        }
        if (tuixiuxinxi.getRetirementDate() == null) {
            return R.error("退休日期不能为空");
        }

        // 关联员工信息自动填充
        YuangongEntity yuangong = yuangongService.selectById(tuixiuxinxi.getYuangongId());
        if (yuangong == null) {
            return R.error("员工不存在");
        }

        tuixiuxinxi.setYuangonggonghao(yuangong.getYuangonggonghao());
        tuixiuxinxi.setXingming(yuangong.getYuangongxingming());
        tuixiuxinxi.setBumen(yuangong.getBumen());
        tuixiuxinxi.setXingbie(yuangong.getXingbie());

        // 如果身份证号为空，从员工信息获取
        if (StrUtil.isBlank(tuixiuxinxi.getIdCard()) && StrUtil.isNotBlank(yuangong.getYuangonggonghao())) {
            // 这里假设员工表有身份证字段，如果没有则需要从其他地方获取
            // tuixiuxinxi.setIdCard(yuangong.getIdCard());
        }

        // 如果出生日期为空，从身份证号解析
        if (tuixiuxinxi.getChushengriqi() == null && StrUtil.isNotBlank(tuixiuxinxi.getIdCard())) {
            Date birthDate = parseBirthDateFromIdCard(tuixiuxinxi.getIdCard());
            if (birthDate != null) {
                tuixiuxinxi.setChushengriqi(birthDate);
            }
        }

        if (tuixiuxinxi.getApplyDate() == null) {
            tuixiuxinxi.setApplyDate(new Date());
        }
        if (StrUtil.isBlank(tuixiuxinxi.getApprovalStatus())) {
            tuixiuxinxi.setApprovalStatus("待审批");
        }
        if (StrUtil.isBlank(tuixiuxinxi.getHandoverStatus())) {
            tuixiuxinxi.setHandoverStatus("未完成");
        }
        if (tuixiuxinxi.getCreateTime() == null) {
            tuixiuxinxi.setCreateTime(new Date());
        }
        if (tuixiuxinxi.getUpdateTime() == null) {
            tuixiuxinxi.setUpdateTime(new Date());
        }

        tuixiuxinxiService.insert(tuixiuxinxi);

        // 自动生成预警记录
        generateWarningRecord(tuixiuxinxi);

        return R.ok();
    }

    /**
     * 前端保存（员工申请退休）
     */
    @RequestMapping("/add")
    @Transactional
    public R add(@RequestBody TuixiuxinxiEntity tuixiuxinxi, HttpServletRequest request){
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 只有员工可以申请退休
        if (!"yuangong".equals(tableName) || userId == null) {
            return R.error("只有员工可以申请退休");
        }

        // 数据校验
        if (StrUtil.isBlank(tuixiuxinxi.getRetirementType())) {
            return R.error("退休类型不能为空");
        }
        if (tuixiuxinxi.getRetirementDate() == null) {
            return R.error("退休日期不能为空");
        }

        // 关联员工信息
        YuangongEntity yuangong = yuangongService.selectById(userId);
        if (yuangong == null) {
            return R.error("员工信息不存在");
        }

        tuixiuxinxi.setYuangongId(userId);
        tuixiuxinxi.setYuangonggonghao(yuangong.getYuangonggonghao());
        tuixiuxinxi.setXingming(yuangong.getYuangongxingming());
        tuixiuxinxi.setBumen(yuangong.getBumen());
        tuixiuxinxi.setXingbie(yuangong.getXingbie());

        if (tuixiuxinxi.getApplyDate() == null) {
            tuixiuxinxi.setApplyDate(new Date());
        }
        tuixiuxinxi.setApprovalStatus("待审批");
        tuixiuxinxi.setHandoverStatus("未完成");
        tuixiuxinxi.setCreateTime(new Date());
        tuixiuxinxi.setUpdateTime(new Date());

        tuixiuxinxiService.insert(tuixiuxinxi);

        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody TuixiuxinxiEntity tuixiuxinxi, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        // 权限检查
        TuixiuxinxiEntity old = tuixiuxinxiService.selectById(tuixiuxinxi.getId());
        if (old == null) {
            return R.error("退休信息不存在");
        }

        // 普通管理员只能修改本部门的退休信息（严格检查）
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权修改退休信息");
            }
            if (StringUtils.isBlank(old.getBumen())) {
                return R.error("退休信息缺少部门信息，无法修改");
            }
            // 去除空格后比较
            String userBumen = bumen.trim();
            String recordBumen = old.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权修改其他部门（" + recordBumen + "）的退休信息，您只能修改本部门（" + userBumen + "）的退休信息");
            }
        }
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权修改退休信息");
        }

        // 如果审批已通过，不允许修改
        if ("已通过".equals(old.getApprovalStatus())) {
            return R.error("审批已通过，不允许修改");
        }

        tuixiuxinxi.setUpdateTime(new Date());
        tuixiuxinxiService.updateById(tuixiuxinxi);
        return R.ok();
    }

    /**
     * 发起审批（管理员和普通管理员都可以）
     */
    @RequestMapping("/startApproval/{id}")
    @Transactional
    public R startApproval(@PathVariable("id") Long id, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String username = (String) request.getSession().getAttribute("username");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("只有管理员可以发起审批");
        }

        TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(id);
        if (tuixiuxinxi == null) {
            return R.error("退休信息不存在");
        }

        // 普通管理员只能对本部门员工发起审批，管理员可以发起所有审批
        if ("普管".equals(role) && StringUtils.isNotBlank(bumen) && !bumen.equals(tuixiuxinxi.getBumen())) {
            return R.error("无权对本部门外的员工发起审批");
        }

        if (!"待审批".equals(tuixiuxinxi.getApprovalStatus())) {
            return R.error("当前状态不允许发起审批");
        }

        // 更新状态为审批中
        tuixiuxinxi.setApprovalStatus("审批中");
        tuixiuxinxi.setUpdateTime(new Date());
        tuixiuxinxiService.updateById(tuixiuxinxi);

        // 创建审批记录
        TuixiuShenpiEntity shenpi = new TuixiuShenpiEntity();
        shenpi.setTuixiuId(id);
        shenpi.setShenpiRen(username);
        shenpi.setShenpiJieguo("通过");
        if ("管理员".equals(role)) {
            shenpi.setShenpiYijian("管理员发起审批");
        } else {
            shenpi.setShenpiYijian("普通管理员初审通过");
        }
        shenpi.setShenpiTime(new Date());
        tuixiuShenpiService.insert(shenpi);

        return R.ok("审批流程已启动");
    }

    /**
     * 审批操作（部门负责人或高级管理员）
     */
    @RequestMapping("/approve")
    @Transactional
    public R approve(@RequestBody Map<String, Object> params, HttpServletRequest request){
        Long tuixiuId = Long.valueOf(params.get("tuixiuId").toString());
        String shenpiJieguo = params.get("shenpiJieguo").toString(); // 通过/驳回
        String shenpiYijian = params.getOrDefault("shenpiYijian", "").toString();
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String username = (String) request.getSession().getAttribute("username");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权进行审批操作");
        }

        TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(tuixiuId);
        if (tuixiuxinxi == null) {
            return R.error("退休信息不存在");
        }

        // 普通管理员只能审批本部门的退休信息（严格检查）
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权进行审批操作");
            }
            if (StringUtils.isBlank(tuixiuxinxi.getBumen())) {
                return R.error("退休信息缺少部门信息，无法审批");
            }
            // 去除空格后比较
            String userBumen = bumen.trim();
            String recordBumen = tuixiuxinxi.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权审批其他部门（" + recordBumen + "）的退休信息，您只能审批本部门（" + userBumen + "）的退休信息");
            }
        }

        if (!"审批中".equals(tuixiuxinxi.getApprovalStatus())) {
            return R.error("当前状态不允许审批");
        }

        // 创建审批记录
        TuixiuShenpiEntity shenpi = new TuixiuShenpiEntity();
        shenpi.setTuixiuId(tuixiuId);
        shenpi.setShenpiRen(username);
        shenpi.setShenpiJieguo(shenpiJieguo);
        shenpi.setShenpiYijian(shenpiYijian);
        shenpi.setShenpiTime(new Date());
        tuixiuShenpiService.insert(shenpi);

        // 更新审批状态
        if ("驳回".equals(shenpiJieguo)) {
            tuixiuxinxi.setApprovalStatus("已驳回");
        } else if ("管理员".equals(role)) {
            // 高级管理员终审通过
            tuixiuxinxi.setApprovalStatus("已通过");
            tuixiuxinxi.setUpdateTime(new Date());
            tuixiuxinxiService.updateById(tuixiuxinxi);

            // 数据联动：更新员工状态为已退休
            updateEmployeeStatus(tuixiuxinxi);

            // 自动生成待遇清算记录
            createDaiyuRecord(tuixiuxinxi);
        } else {
            // 部门负责人审核通过，继续流转
            tuixiuxinxi.setApprovalStatus("审批中");
        }
        tuixiuxinxi.setUpdateTime(new Date());
        tuixiuxinxiService.updateById(tuixiuxinxi);

        return R.ok("审批完成");
    }

    /**
     * 标记交接完成
     */
    @RequestMapping("/markHandover/{id}")
    @Transactional
    public R markHandover(@PathVariable("id") Long id, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(id);
        if (tuixiuxinxi == null) {
            return R.error("退休信息不存在");
        }

        // 权限检查（严格检查）
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权操作");
            }
            if (StringUtils.isBlank(tuixiuxinxi.getBumen())) {
                return R.error("退休信息缺少部门信息，无法操作");
            }
            // 去除空格后比较
            String userBumen = bumen.trim();
            String recordBumen = tuixiuxinxi.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权操作其他部门（" + recordBumen + "）的退休信息，您只能操作本部门（" + userBumen + "）的退休信息");
            }
        }
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权操作");
        }

        tuixiuxinxi.setHandoverStatus("已完成");
        tuixiuxinxi.setUpdateTime(new Date());
        tuixiuxinxiService.updateById(tuixiuxinxi);

        return R.ok("交接状态已更新");
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        if (!"管理员".equals(role)) {
            return R.error("只有高级管理员可以删除退休信息");
        }

        tuixiuxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 获取审批记录列表
     */
    @RequestMapping("/shenpi/list/{tuixiuId}")
    public R getShenpiList(@PathVariable("tuixiuId") Long tuixiuId, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 权限检查：先查询退休信息，检查是否有权限查看
        TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(tuixiuId);
        if (tuixiuxinxi == null) {
            return R.error("退休信息不存在");
        }

        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null && !yuangong.getYuangonggonghao().equals(tuixiuxinxi.getYuangonggonghao())) {
                return R.error("无权查看其他员工的审批记录");
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen) && !bumen.equals(tuixiuxinxi.getBumen())) {
            return R.error("无权查看其他部门的审批记录");
        }

        List<TuixiuShenpiEntity> list = tuixiuShenpiService.selectList(
                new EntityWrapper<TuixiuShenpiEntity>().eq("tuixiu_id", tuixiuId).orderBy("shenpi_time", false)
        );
        return R.ok().put("data", list);
    }

    /**
     * 获取待遇列表（关联查询）
     */
    @RequestMapping("/daiyu/list")
    public R getDaiyuList(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 先查询已通过的退休信息
        EntityWrapper<TuixiuxinxiEntity> ew = new EntityWrapper<TuixiuxinxiEntity>();
        ew.eq("approval_status", "已通过");
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            YuangongEntity yuangong = yuangongService.selectById(userId);
            if (yuangong != null) {
                ew.eq("yuangonggonghao", yuangong.getYuangonggonghao());
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的待遇信息
            ew.eq("bumen", bumen);
        }
        // 管理员可以查看全部，不需要额外过滤
        
        if (params.containsKey("xingming")) {
            ew.like("xingming", params.get("xingming").toString().replace("%", ""));
        }
        
        List<TuixiuxinxiEntity> tuixiuList = tuixiuxinxiService.selectList(ew);
        List<Map<String, Object>> resultList = new ArrayList<>();
        
        for (TuixiuxinxiEntity tuixiu : tuixiuList) {
            Map<String, Object> map = new java.util.HashMap<>();
            map.put("tuixiuId", tuixiu.getId());
            map.put("xingming", tuixiu.getXingming());
            map.put("yuangonggonghao", tuixiu.getYuangonggonghao());
            map.put("bumen", tuixiu.getBumen());
            
            // 查询对应的待遇信息
            TuixiuDaiyuEntity daiyu = tuixiuDaiyuService.selectOne(
                    new EntityWrapper<TuixiuDaiyuEntity>().eq("tuixiu_id", tuixiu.getId())
            );
            
            if (daiyu != null) {
                map.put("id", daiyu.getId());
                map.put("yanglaojinBase", daiyu.getYanglaojinBase());
                map.put("yanglaojinMonthly", daiyu.getYanglaojinMonthly());
                map.put("yiliaoStatus", daiyu.getYiliaoStatus());
                map.put("shebaoClearStatus", daiyu.getShebaoClearStatus());
                map.put("gongjijinClearStatus", daiyu.getGongjijinClearStatus());
                map.put("clearDate", daiyu.getClearDate());
                map.put("remark", daiyu.getRemark());
            } else {
                // 如果没有待遇记录，显示默认值
                map.put("id", null);
                map.put("yanglaojinBase", null);
                map.put("yanglaojinMonthly", null);
                map.put("yiliaoStatus", "未办理");
                map.put("shebaoClearStatus", "未清算");
                map.put("gongjijinClearStatus", "未清算");
                map.put("clearDate", null);
                map.put("remark", null);
            }
            
            resultList.add(map);
        }
        
        return R.ok().put("data", resultList);
    }

    /**
     * 更新待遇信息
     */
    @RequestMapping("/daiyu/update")
    @Transactional
    public R updateDaiyu(@RequestBody TuixiuDaiyuEntity daiyu, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        
        if (!"管理员".equals(role)) {
            return R.error("只有管理员可以更新待遇信息");
        }

        // 权限检查：普通管理员只能更新本部门的待遇信息（虽然上面已经限制了只有管理员可以更新，但为了安全还是检查一下）
        if (daiyu.getTuixiuId() != null) {
            TuixiuxinxiEntity tuixiuxinxi = tuixiuxinxiService.selectById(daiyu.getTuixiuId());
            if (tuixiuxinxi != null && "普管".equals(role) && StringUtils.isNotBlank(bumen) && !bumen.equals(tuixiuxinxi.getBumen())) {
                return R.error("无权更新其他部门的待遇信息");
            }
        }

        if (daiyu.getId() == null) {
            tuixiuDaiyuService.insert(daiyu);
        } else {
            tuixiuDaiyuService.updateById(daiyu);
        }

        return R.ok();
    }

    /**
     * 获取预警列表
     */
    @RequestMapping("/yujing/list")
    public R getYujingList(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<TuixiuYujingEntity> ew = new EntityWrapper<TuixiuYujingEntity>();

        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员查看本部门员工的预警
            List<YuangongEntity> yuangongList = yuangongService.selectList(
                    new EntityWrapper<YuangongEntity>().eq("bumen", bumen)
            );
            if (yuangongList.isEmpty()) {
                Map<String, Object> emptyResult = new java.util.HashMap<>();
                emptyResult.put("list", new ArrayList<>());
                emptyResult.put("total", 0);
                emptyResult.put("page", 1);
                emptyResult.put("limit", 10);
                return R.ok().put("data", emptyResult);
            }
            List<Long> yuangongIds = new ArrayList<>();
            for (YuangongEntity y : yuangongList) {
                yuangongIds.add(y.getId());
            }
            ew.in("yuangong_id", yuangongIds);
        }

        // 添加筛选条件
        if (params.containsKey("warningLevel") && params.get("warningLevel") != null && !params.get("warningLevel").toString().isEmpty()) {
            ew.eq("warning_level", params.get("warningLevel"));
        }
        if (params.containsKey("handled") && params.get("handled") != null) {
            ew.eq("handled", params.get("handled"));
        }

        // 添加排序
        ew.orderBy("warning_time", false);
        
        PageUtils page = tuixiuYujingService.queryPage(params, ew);
        
        // 关联员工信息，添加员工姓名
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            TuixiuYujingEntity yujing = (TuixiuYujingEntity) item;
            Map<String, Object> map = new java.util.HashMap<>();
            map.put("id", yujing.getId());
            map.put("yuangongId", yujing.getYuangongId());
            map.put("predictRetirementDate", yujing.getPredictRetirementDate());
            map.put("warningTime", yujing.getWarningTime());
            map.put("warningLevel", yujing.getWarningLevel());
            map.put("handled", yujing.getHandled());
            map.put("remark", yujing.getRemark());
            
            // 关联查询员工姓名
            if (yujing.getYuangongId() != null) {
                YuangongEntity yuangong = yuangongService.selectById(yujing.getYuangongId());
                if (yuangong != null) {
                    map.put("yuangongName", yuangong.getYuangongxingming());
                } else {
                    map.put("yuangongName", "");
                }
            } else {
                map.put("yuangongName", "");
            }
            
            resultList.add(map);
        }
        
        Map<String, Object> result = new java.util.HashMap<>();
        result.put("list", resultList);
        result.put("total", page.getTotal());
        result.put("page", page.getCurrPage());
        result.put("limit", page.getPageSize());
        
        return R.ok().put("data", result);
    }

    /**
     * 处理预警
     */
    @RequestMapping("/yujing/handle/{id}")
    @Transactional
    public R handleYujing(@PathVariable("id") Long id, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权处理预警");
        }

        TuixiuYujingEntity yujing = tuixiuYujingService.selectById(id);
        if (yujing == null) {
            return R.error("预警记录不存在");
        }

        yujing.setHandled(1);
        tuixiuYujingService.updateById(yujing);

        return R.ok("预警已处理");
    }

    // ========== 私有辅助方法 ==========

    /**
     * 从身份证号解析出生日期
     */
    private Date parseBirthDateFromIdCard(String idCard) {
        if (StrUtil.isBlank(idCard) || idCard.length() < 14) {
            return null;
        }
        try {
            String birthStr = idCard.substring(6, 14);
            SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMdd");
            return sdf.parse(birthStr);
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * 计算预计退休日期（根据身份证号和性别）
     */
    private Date calculateRetirementDate(Date birthDate, String gender) {
        if (birthDate == null) {
            return null;
        }
        Calendar cal = Calendar.getInstance();
        cal.setTime(birthDate);
        // 男性60岁，女性55岁（简化处理，实际应根据政策调整）
        int retirementAge = ("女".equals(gender) || "female".equalsIgnoreCase(gender)) ? 55 : 60;
        cal.add(Calendar.YEAR, retirementAge);
        return cal.getTime();
    }

    /**
     * 生成预警记录
     */
    private void generateWarningRecord(TuixiuxinxiEntity tuixiuxinxi) {
        if (tuixiuxinxi.getYuangongId() == null || tuixiuxinxi.getRetirementDate() == null) {
            return;
        }

        Date retirementDate = tuixiuxinxi.getRetirementDate();
        Date now = new Date();
        Calendar cal = Calendar.getInstance();

        // 提前3年预警
        cal.setTime(retirementDate);
        cal.add(Calendar.YEAR, -3);
        Date warning3Year = cal.getTime();
        if (now.after(warning3Year) && now.before(retirementDate)) {
            createWarningIfNotExists(tuixiuxinxi.getYuangongId(), retirementDate, "提前3年");
        }

        // 提前1年预警
        cal.setTime(retirementDate);
        cal.add(Calendar.YEAR, -1);
        Date warning1Year = cal.getTime();
        if (now.after(warning1Year) && now.before(retirementDate)) {
            createWarningIfNotExists(tuixiuxinxi.getYuangongId(), retirementDate, "提前1年");
        }

        // 提前半年预警
        cal.setTime(retirementDate);
        cal.add(Calendar.MONTH, -6);
        Date warning6Month = cal.getTime();
        if (now.after(warning6Month) && now.before(retirementDate)) {
            createWarningIfNotExists(tuixiuxinxi.getYuangongId(), retirementDate, "提前半年");
        }
    }

    /**
     * 创建预警记录（如果不存在）
     */
    private void createWarningIfNotExists(Long yuangongId, Date retirementDate, String warningLevel) {
        List<TuixiuYujingEntity> existing = tuixiuYujingService.selectList(
                new EntityWrapper<TuixiuYujingEntity>()
                        .eq("yuangong_id", yuangongId)
                        .eq("warning_level", warningLevel)
                        .eq("handled", 0)
        );
        if (existing.isEmpty()) {
            TuixiuYujingEntity yujing = new TuixiuYujingEntity();
            yujing.setYuangongId(yuangongId);
            yujing.setPredictRetirementDate(retirementDate);
            yujing.setWarningTime(new Date());
            yujing.setWarningLevel(warningLevel);
            yujing.setHandled(0);
            tuixiuYujingService.insert(yujing);
        }
    }

    /**
     * 更新员工状态为已退休
     */
    private void updateEmployeeStatus(TuixiuxinxiEntity tuixiuxinxi) {
        if (tuixiuxinxi.getYuangongId() != null) {
            YuangongEntity yuangong = yuangongService.selectById(tuixiuxinxi.getYuangongId());
            if (yuangong != null) {
                // 这里假设员工表有状态字段，如果没有则需要添加
                // yuangong.setStatus("已退休");
                // yuangongService.updateById(yuangong);
            }
        }
    }

    /**
     * 创建待遇清算记录
     */
    private void createDaiyuRecord(TuixiuxinxiEntity tuixiuxinxi) {
        // 检查是否已存在
        TuixiuDaiyuEntity existing = tuixiuDaiyuService.selectOne(
                new EntityWrapper<TuixiuDaiyuEntity>().eq("tuixiu_id", tuixiuxinxi.getId())
        );
        if (existing == null) {
            TuixiuDaiyuEntity daiyu = new TuixiuDaiyuEntity();
            daiyu.setTuixiuId(tuixiuxinxi.getId());
            daiyu.setYanglaojinBase(BigDecimal.ZERO);
            daiyu.setYanglaojinMonthly(BigDecimal.ZERO);
            daiyu.setYiliaoStatus("未办理");
            daiyu.setShebaoClearStatus("未清算");
            daiyu.setGongjijinClearStatus("未清算");
            tuixiuDaiyuService.insert(daiyu);
        }
    }
}

