package com.controller;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.http.HttpServletRequest;

import cn.hutool.core.util.StrUtil;
import com.entity.LizhiShenqingEntity;
import com.entity.LizhiShenpiEntity;
import com.entity.LizhiJiaojieEntity;
import com.entity.LizhiJiesuanEntity;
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
 * 离职申请管理
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@RestController
@RequestMapping("/lizhishenqing")
public class LizhiShenqingController {
    @Autowired
    private LizhiShenqingService lizhiShenqingService;

    @Autowired
    private LizhiShenpiService lizhiShenpiService;

    @Autowired
    private LizhiJiaojieService lizhiJiaojieService;

    @Autowired
    private LizhiJiesuanService lizhiJiesuanService;

    @Autowired
    private YuangongService yuangongService;

    /**
     * 后端列表（离职申请列表）
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, LizhiShenqingEntity lizhiShenqing,
                  HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<LizhiShenqingEntity> ew = new EntityWrapper<LizhiShenqingEntity>();

        // 权限控制：员工只能查看自己的离职申请
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的离职申请
            ew.eq("bumen", bumen);
        }
        // 管理员可以查看全部，不需要额外过滤

        // 多条件查询
        // 按员工姓名查询
        if (params.containsKey("xingming") && StringUtils.isNotBlank(params.get("xingming").toString())) {
            ew.like("xingming", params.get("xingming").toString().trim());
        }

        // 按部门筛选
        if (params.containsKey("bumen") && StringUtils.isNotBlank(params.get("bumen").toString())) {
            ew.eq("bumen", params.get("bumen"));
        }

        // 按离职类型筛选
        if (params.containsKey("lizhiType") && StringUtils.isNotBlank(params.get("lizhiType").toString())) {
            ew.eq("lizhi_type", params.get("lizhiType"));
        }

        // 按离职原因筛选
        if (params.containsKey("lizhiReason") && StringUtils.isNotBlank(params.get("lizhiReason").toString())) {
            ew.like("lizhi_reason", params.get("lizhiReason").toString().trim());
        }

        // 按审批状态筛选
        if (params.containsKey("approvalStatus") && StringUtils.isNotBlank(params.get("approvalStatus").toString())) {
            ew.eq("approval_status", params.get("approvalStatus"));
        }

        // 按申请日期范围查询
        if (params.containsKey("applyDateStart") && StringUtils.isNotBlank(params.get("applyDateStart").toString())) {
            ew.ge("apply_date", params.get("applyDateStart"));
        }
        if (params.containsKey("applyDateEnd") && StringUtils.isNotBlank(params.get("applyDateEnd").toString())) {
            ew.le("apply_date", params.get("applyDateEnd"));
        }

        // 按计划离职日期范围查询
        if (params.containsKey("planLizhiDateStart") && StringUtils.isNotBlank(params.get("planLizhiDateStart").toString())) {
            ew.ge("plan_lizhi_date", params.get("planLizhiDateStart"));
        }
        if (params.containsKey("planLizhiDateEnd") && StringUtils.isNotBlank(params.get("planLizhiDateEnd").toString())) {
            ew.le("plan_lizhi_date", params.get("planLizhiDateEnd"));
        }

        PageUtils page = lizhiShenqingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lizhiShenqing), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(LizhiShenqingEntity lizhiShenqing, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LizhiShenqingEntity> ew = new EntityWrapper<LizhiShenqingEntity>();
        
        // 权限控制
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            ew.eq("bumen", bumen);
        }
        
        ew.allEq(MPUtil.allEQMapPre(lizhiShenqing, "lizhishenqing"));
        List<LizhiShenqingEntity> list = lizhiShenqingService.selectList(ew);
        return R.ok().put("data", list);
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(LizhiShenqingEntity lizhiShenqing){
        EntityWrapper<LizhiShenqingEntity> ew = new EntityWrapper<LizhiShenqingEntity>();
        ew.allEq(MPUtil.allEQMapPre(lizhiShenqing, "lizhishenqing"));
        LizhiShenqingEntity lizhiShenqingEntity = lizhiShenqingService.selectOne(ew);
        return R.ok("查询离职申请成功").put("data", lizhiShenqingEntity);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request){
        LizhiShenqingEntity lizhiShenqing = lizhiShenqingService.selectById(id);
        if (lizhiShenqing == null) {
            return R.error("离职申请不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if ("yuangong".equals(tableName) && userId != null) {
            if (!userId.equals(lizhiShenqing.getYuangongId())) {
                return R.error("无权查看其他员工的离职申请");
            }
        } else if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权查看离职申请");
            }
            if (StringUtils.isBlank(lizhiShenqing.getBumen())) {
                return R.error("离职申请缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = lizhiShenqing.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权查看其他部门（" + recordBumen + "）的离职申请，您只能查看本部门（" + userBumen + "）的离职申请");
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("lizhiShenqing", lizhiShenqing);

        // 查询关联的审批记录
        List<LizhiShenpiEntity> shenpiList = lizhiShenpiService.selectList(
                new EntityWrapper<LizhiShenpiEntity>().eq("lizhi_id", id).orderBy("shenpi_time", false)
        );
        result.put("shenpiList", shenpiList);

        // 查询交接记录
        LizhiJiaojieEntity jiaojie = lizhiJiaojieService.selectOne(
                new EntityWrapper<LizhiJiaojieEntity>().eq("lizhi_id", id)
        );
        result.put("jiaojie", jiaojie);

        // 查询结算记录
        LizhiJiesuanEntity jiesuan = lizhiJiesuanService.selectOne(
                new EntityWrapper<LizhiJiesuanEntity>().eq("lizhi_id", id)
        );
        result.put("jiesuan", jiesuan);

        return R.ok().put("data", result);
    }

    /**
     * 后端保存（新增离职申请）
     */
    @RequestMapping("/save")
    @Transactional
    public R save(@RequestBody LizhiShenqingEntity lizhiShenqing, HttpServletRequest request){
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 只有员工可以提交离职申请
        if (!"yuangong".equals(tableName) || userId == null) {
            return R.error("只有员工可以提交离职申请");
        }

        // 数据校验
        if (StrUtil.isBlank(lizhiShenqing.getLizhiType())) {
            return R.error("离职类型不能为空");
        }
        if (StrUtil.isBlank(lizhiShenqing.getLizhiReason())) {
            return R.error("离职原因不能为空");
        }
        if (lizhiShenqing.getApplyDate() == null) {
            return R.error("申请日期不能为空");
        }
        if (lizhiShenqing.getPlanLizhiDate() == null) {
            return R.error("计划离职日期不能为空");
        }

        // 关联员工信息
        YuangongEntity yuangong = yuangongService.selectById(userId);
        if (yuangong == null) {
            return R.error("员工信息不存在");
        }

        lizhiShenqing.setYuangongId(userId);
        lizhiShenqing.setYuangonggonghao(yuangong.getYuangonggonghao());
        lizhiShenqing.setXingming(yuangong.getYuangongxingming());
        lizhiShenqing.setBumen(yuangong.getBumen());
        lizhiShenqing.setZhiwei(yuangong.getZhiwei());

        // 设置默认值
        if (StrUtil.isBlank(lizhiShenqing.getApprovalStatus())) {
            lizhiShenqing.setApprovalStatus("待审批");
        }
        if (StrUtil.isBlank(lizhiShenqing.getHandoverStatus())) {
            lizhiShenqing.setHandoverStatus("未交接");
        }
        if (StrUtil.isBlank(lizhiShenqing.getFinalStatus())) {
            lizhiShenqing.setFinalStatus("流程中");
        }
        lizhiShenqing.setCreateTime(new Date());
        lizhiShenqing.setUpdateTime(new Date());

        lizhiShenqingService.insert(lizhiShenqing);

        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody LizhiShenqingEntity lizhiShenqing, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 权限检查
        LizhiShenqingEntity old = lizhiShenqingService.selectById(lizhiShenqing.getId());
        if (old == null) {
            return R.error("离职申请不存在");
        }

        // 员工只能修改自己的待审批状态的申请
        if ("yuangong".equals(tableName) && userId != null) {
            if (!userId.equals(old.getYuangongId())) {
                return R.error("无权修改其他员工的离职申请");
            }
            if (!"待审批".equals(old.getApprovalStatus())) {
                return R.error("只有待审批状态的申请可以修改");
            }
        } else if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权修改离职申请");
            }
            if (StringUtils.isBlank(old.getBumen())) {
                return R.error("离职申请缺少部门信息，无法修改");
            }
            String userBumen = bumen.trim();
            String recordBumen = old.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权修改其他部门（" + recordBumen + "）的离职申请，您只能修改本部门（" + userBumen + "）的离职申请");
            }
        }
        if (!"管理员".equals(role) && !"普管".equals(role) && !"yuangong".equals(tableName)) {
            return R.error("无权修改离职申请");
        }

        lizhiShenqing.setUpdateTime(new Date());
        lizhiShenqingService.updateById(lizhiShenqing);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        // 只有管理员和普通管理员可以删除
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权删除离职申请");
        }

        // 普通管理员只能删除本部门的离职申请
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权删除离职申请");
            }
            for (Long id : ids) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(id);
                if (lizhi != null && StringUtils.isNotBlank(lizhi.getBumen())) {
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权删除其他部门（" + recordBumen + "）的离职申请，您只能删除本部门（" + userBumen + "）的离职申请");
                    }
                }
            }
        }

        lizhiShenqingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * ========== 离职审批管理 ==========
     */

    /**
     * 离职审批列表
     */
    @RequestMapping("/shenpi/page")
    public R shenpiPage(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LizhiShenqingEntity> ew = new EntityWrapper<LizhiShenqingEntity>();

        // 权限控制：员工只能查看自己的审批记录
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的审批
            ew.eq("bumen", bumen);
        }

        // 筛选条件
        if (params.containsKey("xingming") && StringUtils.isNotBlank(params.get("xingming").toString())) {
            ew.like("xingming", params.get("xingming").toString().trim());
        }
        if (params.containsKey("bumen") && StringUtils.isNotBlank(params.get("bumen").toString())) {
            ew.eq("bumen", params.get("bumen"));
        }
        if (params.containsKey("lizhiType") && StringUtils.isNotBlank(params.get("lizhiType").toString())) {
            ew.eq("lizhi_type", params.get("lizhiType"));
        }
        if (params.containsKey("approvalStatus") && StringUtils.isNotBlank(params.get("approvalStatus").toString())) {
            ew.eq("approval_status", params.get("approvalStatus"));
        }

        PageUtils page = lizhiShenqingService.queryPage(params, MPUtil.sort(MPUtil.between(ew, params), params));
        
        // 关联查询审批记录
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            LizhiShenqingEntity lizhi = (LizhiShenqingEntity) item;
            Map<String, Object> map = new HashMap<>();
            map.put("id", lizhi.getId());
            map.put("yuangongId", lizhi.getYuangongId());
            map.put("yuangonggonghao", lizhi.getYuangonggonghao());
            map.put("xingming", lizhi.getXingming());
            map.put("bumen", lizhi.getBumen());
            map.put("zhiwei", lizhi.getZhiwei());
            map.put("lizhiType", lizhi.getLizhiType());
            map.put("lizhiReason", lizhi.getLizhiReason());
            map.put("applyDate", lizhi.getApplyDate());
            map.put("planLizhiDate", lizhi.getPlanLizhiDate());
            map.put("approvalStatus", lizhi.getApprovalStatus());
            map.put("handoverStatus", lizhi.getHandoverStatus());
            map.put("finalStatus", lizhi.getFinalStatus());
            map.put("remark", lizhi.getRemark());
            map.put("createTime", lizhi.getCreateTime());
            map.put("updateTime", lizhi.getUpdateTime());
            
            // 查询审批记录
            List<LizhiShenpiEntity> shenpiList = lizhiShenpiService.selectList(
                    new EntityWrapper<LizhiShenpiEntity>().eq("lizhi_id", lizhi.getId()).orderBy("shenpi_time", false)
            );
            map.put("shenpiList", shenpiList);
            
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
     * 审批操作（通过/驳回）
     */
    @RequestMapping("/shenpi/approve")
    @Transactional
    public R approve(@RequestBody Map<String, Object> params, HttpServletRequest request){
        Long lizhiId = Long.valueOf(params.get("lizhiId").toString());
        String shenpiJieguo = params.get("shenpiJieguo").toString(); // 通过/驳回
        String shenpiYijian = params.getOrDefault("shenpiYijian", "").toString();
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String username = (String) request.getSession().getAttribute("username");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权进行审批操作");
        }

        LizhiShenqingEntity lizhiShenqing = lizhiShenqingService.selectById(lizhiId);
        if (lizhiShenqing == null) {
            return R.error("离职申请不存在");
        }

        // 普通管理员只能审批本部门的离职申请（严格检查）
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权进行审批操作");
            }
            if (StringUtils.isBlank(lizhiShenqing.getBumen())) {
                return R.error("离职申请缺少部门信息，无法审批");
            }
            String userBumen = bumen.trim();
            String recordBumen = lizhiShenqing.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权审批其他部门（" + recordBumen + "）的离职申请，您只能审批本部门（" + userBumen + "）的离职申请");
            }
        }

        if (!"待审批".equals(lizhiShenqing.getApprovalStatus())) {
            return R.error("当前状态不允许审批");
        }

        // 创建审批记录
        LizhiShenpiEntity shenpi = new LizhiShenpiEntity();
        shenpi.setLizhiId(lizhiId);
        shenpi.setShenpiRenId(userId);
        shenpi.setShenpiRenName(username);
        shenpi.setShenpiJieguo(shenpiJieguo);
        shenpi.setShenpiYijian(shenpiYijian);
        shenpi.setShenpiTime(new Date());
        lizhiShenpiService.insert(shenpi);

        // 更新审批状态
        if ("通过".equals(shenpiJieguo)) {
            lizhiShenqing.setApprovalStatus("已通过");
            // 自动创建交接记录
            LizhiJiaojieEntity jiaojie = lizhiJiaojieService.selectOne(
                    new EntityWrapper<LizhiJiaojieEntity>().eq("lizhi_id", lizhiId)
            );
            if (jiaojie == null) {
                jiaojie = new LizhiJiaojieEntity();
                jiaojie.setLizhiId(lizhiId);
                jiaojie.setJiaojieStatus("未完成");
                lizhiJiaojieService.insert(jiaojie);
            }
        } else {
            lizhiShenqing.setApprovalStatus("已驳回");
        }
        lizhiShenqing.setUpdateTime(new Date());
        lizhiShenqingService.updateById(lizhiShenqing);

        return R.ok("审批完成");
    }

    /**
     * ========== 交接管理 ==========
     */

    /**
     * 交接记录列表
     */
    @RequestMapping("/jiaojie/page")
    public R jiaojiePage(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LizhiJiaojieEntity> ew = new EntityWrapper<LizhiJiaojieEntity>();

        // 权限控制：员工只能查看自己的交接记录
        if ("yuangong".equals(tableName) && userId != null) {
            // 先查询该员工的离职申请ID列表
            List<LizhiShenqingEntity> lizhiList = lizhiShenqingService.selectList(
                    new EntityWrapper<LizhiShenqingEntity>().eq("yuangong_id", userId)
            );
            if (lizhiList.isEmpty()) {
                ew.eq("id", -1); // 不存在的ID
            } else {
                List<Long> lizhiIds = new ArrayList<>();
                for (LizhiShenqingEntity l : lizhiList) {
                    lizhiIds.add(l.getId());
                }
                ew.in("lizhi_id", lizhiIds);
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门员工的交接记录
            List<LizhiShenqingEntity> lizhiList = lizhiShenqingService.selectList(
                    new EntityWrapper<LizhiShenqingEntity>().eq("bumen", bumen)
            );
            if (lizhiList.isEmpty()) {
                ew.eq("id", -1);
            } else {
                List<Long> lizhiIds = new ArrayList<>();
                for (LizhiShenqingEntity l : lizhiList) {
                    lizhiIds.add(l.getId());
                }
                ew.in("lizhi_id", lizhiIds);
            }
        }

        // 按交接状态筛选
        if (params.containsKey("jiaojieStatus") && StringUtils.isNotBlank(params.get("jiaojieStatus").toString())) {
            ew.eq("jiaojie_status", params.get("jiaojieStatus"));
        }

        PageUtils page = lizhiJiaojieService.queryPage(params, MPUtil.sort(MPUtil.between(ew, params), params));
        
        // 关联查询离职申请信息
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            LizhiJiaojieEntity jiaojie = (LizhiJiaojieEntity) item;
            Map<String, Object> map = new HashMap<>();
            map.put("id", jiaojie.getId());
            map.put("lizhiId", jiaojie.getLizhiId());
            map.put("jiaojieContent", jiaojie.getJiaojieContent());
            map.put("jiaojieRen", jiaojie.getJiaojieRen());
            map.put("jiaojieDate", jiaojie.getJiaojieDate());
            map.put("jiaojieStatus", jiaojie.getJiaojieStatus());
            map.put("remark", jiaojie.getRemark());
            
            // 关联查询离职申请信息
            if (jiaojie.getLizhiId() != null) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiaojie.getLizhiId());
                if (lizhi != null) {
                    map.put("xingming", lizhi.getXingming());
                    map.put("yuangonggonghao", lizhi.getYuangonggonghao());
                    map.put("bumen", lizhi.getBumen());
                    map.put("zhiwei", lizhi.getZhiwei());
                    map.put("planLizhiDate", lizhi.getPlanLizhiDate());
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
     * 交接详情
     */
    @RequestMapping("/jiaojie/info/{id}")
    public R jiaojieInfo(@PathVariable("id") Long id, HttpServletRequest request){
        LizhiJiaojieEntity jiaojie = lizhiJiaojieService.selectById(id);
        if (jiaojie == null) {
            return R.error("交接记录不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if (jiaojie.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiaojie.getLizhiId());
            if (lizhi != null) {
                if ("yuangong".equals(tableName) && userId != null) {
                    if (!userId.equals(lizhi.getYuangongId())) {
                        return R.error("无权查看其他员工的交接记录");
                    }
                } else if ("普管".equals(role)) {
                    if (StringUtils.isBlank(bumen)) {
                        return R.error("无法获取部门信息，无权查看交接记录");
                    }
                    if (StringUtils.isBlank(lizhi.getBumen())) {
                        return R.error("离职申请缺少部门信息");
                    }
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权查看其他部门（" + recordBumen + "）的交接记录，您只能查看本部门（" + userBumen + "）的交接记录");
                    }
                }
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("jiaojie", jiaojie);
        
        if (jiaojie.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiaojie.getLizhiId());
            if (lizhi != null) {
                result.put("lizhi", lizhi);
            }
        }

        return R.ok().put("data", result);
    }

    /**
     * 标记交接完成
     */
    @RequestMapping("/jiaojie/complete/{id}")
    @Transactional
    public R jiaojieComplete(@PathVariable("id") Long id, @RequestBody Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权标记交接完成");
        }

        LizhiJiaojieEntity jiaojie = lizhiJiaojieService.selectById(id);
        if (jiaojie == null) {
            return R.error("交接记录不存在");
        }

        // 普通管理员只能标记本部门员工的交接完成
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权操作");
            }
            if (jiaojie.getLizhiId() != null) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiaojie.getLizhiId());
                if (lizhi != null && StringUtils.isNotBlank(lizhi.getBumen())) {
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权操作其他部门（" + recordBumen + "）的交接记录，您只能操作本部门（" + userBumen + "）的交接记录");
                    }
                }
            }
        }

        jiaojie.setJiaojieStatus("已完成");
        if (params.containsKey("jiaojieRen") && StringUtils.isNotBlank(params.get("jiaojieRen").toString())) {
            jiaojie.setJiaojieRen(params.get("jiaojieRen").toString());
        }
        if (params.containsKey("jiaojieContent") && StringUtils.isNotBlank(params.get("jiaojieContent").toString())) {
            jiaojie.setJiaojieContent(params.get("jiaojieContent").toString());
        }
        if (params.containsKey("remark") && StringUtils.isNotBlank(params.get("remark").toString())) {
            jiaojie.setRemark(params.get("remark").toString());
        }
        jiaojie.setJiaojieDate(new Date());
        lizhiJiaojieService.updateById(jiaojie);

        // 更新离职申请的交接状态
        if (jiaojie.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiaojie.getLizhiId());
            if (lizhi != null) {
                lizhi.setHandoverStatus("已交接");
                lizhi.setUpdateTime(new Date());
                lizhiShenqingService.updateById(lizhi);
            }
        }

        return R.ok("交接状态已更新");
    }

    /**
     * ========== 离职结算管理 ==========
     */

    /**
     * 结算记录列表
     */
    @RequestMapping("/jiesuan/page")
    public R jiesuanPage(@RequestParam Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        EntityWrapper<LizhiJiesuanEntity> ew = new EntityWrapper<LizhiJiesuanEntity>();

        // 权限控制：员工只能查看自己的结算记录
        if ("yuangong".equals(tableName) && userId != null) {
            // 先查询该员工的离职申请ID列表
            List<LizhiShenqingEntity> lizhiList = lizhiShenqingService.selectList(
                    new EntityWrapper<LizhiShenqingEntity>().eq("yuangong_id", userId)
            );
            if (lizhiList.isEmpty()) {
                ew.eq("id", -1); // 不存在的ID
            } else {
                List<Long> lizhiIds = new ArrayList<>();
                for (LizhiShenqingEntity l : lizhiList) {
                    lizhiIds.add(l.getId());
                }
                ew.in("lizhi_id", lizhiIds);
            }
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门员工的结算记录
            List<LizhiShenqingEntity> lizhiList = lizhiShenqingService.selectList(
                    new EntityWrapper<LizhiShenqingEntity>().eq("bumen", bumen)
            );
            if (lizhiList.isEmpty()) {
                ew.eq("id", -1);
            } else {
                List<Long> lizhiIds = new ArrayList<>();
                for (LizhiShenqingEntity l : lizhiList) {
                    lizhiIds.add(l.getId());
                }
                ew.in("lizhi_id", lizhiIds);
            }
        }

        // 按结算状态筛选
        if (params.containsKey("shebaoClearStatus") && StringUtils.isNotBlank(params.get("shebaoClearStatus").toString())) {
            ew.eq("shebao_clear_status", params.get("shebaoClearStatus"));
        }
        if (params.containsKey("gongjijinClearStatus") && StringUtils.isNotBlank(params.get("gongjijinClearStatus").toString())) {
            ew.eq("gongjijin_clear_status", params.get("gongjijinClearStatus"));
        }

        PageUtils page = lizhiJiesuanService.queryPage(params, MPUtil.sort(MPUtil.between(ew, params), params));
        
        // 关联查询离职申请信息
        List<Map<String, Object>> resultList = new ArrayList<>();
        for (Object item : page.getList()) {
            LizhiJiesuanEntity jiesuan = (LizhiJiesuanEntity) item;
            Map<String, Object> map = new HashMap<>();
            map.put("id", jiesuan.getId());
            map.put("lizhiId", jiesuan.getLizhiId());
            map.put("lastSalary", jiesuan.getLastSalary());
            map.put("butieJine", jiesuan.getButieJine());
            map.put("koukuanJine", jiesuan.getKoukuanJine());
            map.put("finalSalary", jiesuan.getFinalSalary());
            map.put("shebaoClearStatus", jiesuan.getShebaoClearStatus());
            map.put("gongjijinClearStatus", jiesuan.getGongjijinClearStatus());
            map.put("clearDate", jiesuan.getClearDate());
            map.put("remark", jiesuan.getRemark());
            
            // 关联查询离职申请信息
            if (jiesuan.getLizhiId() != null) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
                if (lizhi != null) {
                    map.put("xingming", lizhi.getXingming());
                    map.put("yuangonggonghao", lizhi.getYuangonggonghao());
                    map.put("bumen", lizhi.getBumen());
                    map.put("zhiwei", lizhi.getZhiwei());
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
     * 结算详情
     */
    @RequestMapping("/jiesuan/info/{id}")
    public R jiesuanInfo(@PathVariable("id") Long id, HttpServletRequest request){
        LizhiJiesuanEntity jiesuan = lizhiJiesuanService.selectById(id);
        if (jiesuan == null) {
            return R.error("结算记录不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if (jiesuan.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
            if (lizhi != null) {
                if ("yuangong".equals(tableName) && userId != null) {
                    if (!userId.equals(lizhi.getYuangongId())) {
                        return R.error("无权查看其他员工的结算记录");
                    }
                } else if ("普管".equals(role)) {
                    if (StringUtils.isBlank(bumen)) {
                        return R.error("无法获取部门信息，无权查看结算记录");
                    }
                    if (StringUtils.isBlank(lizhi.getBumen())) {
                        return R.error("离职申请缺少部门信息");
                    }
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权查看其他部门（" + recordBumen + "）的结算记录，您只能查看本部门（" + userBumen + "）的结算记录");
                    }
                }
            }
        }

        Map<String, Object> result = new HashMap<>();
        result.put("jiesuan", jiesuan);
        
        if (jiesuan.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
            if (lizhi != null) {
                result.put("lizhi", lizhi);
            }
        }

        return R.ok().put("data", result);
    }

    /**
     * 执行结算
     */
    @RequestMapping("/jiesuan/execute/{id}")
    @Transactional
    public R jiesuanExecute(@PathVariable("id") Long id, @RequestBody Map<String, Object> params, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权执行结算操作");
        }

        LizhiJiesuanEntity jiesuan = lizhiJiesuanService.selectById(id);
        if (jiesuan == null) {
            return R.error("结算记录不存在");
        }

        // 普通管理员只能执行本部门员工的结算
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权执行结算");
            }
            if (jiesuan.getLizhiId() != null) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
                if (lizhi != null && StringUtils.isNotBlank(lizhi.getBumen())) {
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权执行其他部门（" + recordBumen + "）的结算，您只能执行本部门（" + userBumen + "）的结算");
                    }
                }
            }
        }

        // 更新结算数据
        if (params.containsKey("lastSalary")) {
            jiesuan.setLastSalary(new BigDecimal(params.get("lastSalary").toString()));
        }
        if (params.containsKey("butieJine")) {
            jiesuan.setButieJine(new BigDecimal(params.get("butieJine").toString()));
        }
        if (params.containsKey("koukuanJine")) {
            jiesuan.setKoukuanJine(new BigDecimal(params.get("koukuanJine").toString()));
        }
        if (params.containsKey("shebaoClearStatus")) {
            jiesuan.setShebaoClearStatus(params.get("shebaoClearStatus").toString());
        }
        if (params.containsKey("gongjijinClearStatus")) {
            jiesuan.setGongjijinClearStatus(params.get("gongjijinClearStatus").toString());
        }
        if (params.containsKey("remark")) {
            jiesuan.setRemark(params.get("remark").toString());
        }

        // 自动计算最终结算工资
        BigDecimal finalSalary = jiesuan.getLastSalary();
        if (jiesuan.getButieJine() != null) {
            finalSalary = finalSalary.add(jiesuan.getButieJine());
        }
        if (jiesuan.getKoukuanJine() != null) {
            finalSalary = finalSalary.subtract(jiesuan.getKoukuanJine());
        }
        jiesuan.setFinalSalary(finalSalary);

        // 如果社保和公积金都已清算，标记结算完成
        if ("已清算".equals(jiesuan.getShebaoClearStatus()) && "已清算".equals(jiesuan.getGongjijinClearStatus())) {
            jiesuan.setClearDate(new Date());
        }

        lizhiJiesuanService.updateById(jiesuan);

        // 更新离职申请的最终状态
        if (jiesuan.getLizhiId() != null) {
            LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
            if (lizhi != null && "已清算".equals(jiesuan.getShebaoClearStatus()) && "已清算".equals(jiesuan.getGongjijinClearStatus())) {
                lizhi.setFinalStatus("已完成");
                lizhi.setUpdateTime(new Date());
                lizhiShenqingService.updateById(lizhi);
            }
        }

        return R.ok("结算操作完成");
    }

    /**
     * 新增结算记录
     */
    @RequestMapping("/jiesuan/save")
    @Transactional
    public R jiesuanSave(@RequestBody LizhiJiesuanEntity jiesuan, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        // 只有管理员和普通管理员可以新增结算
        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权新增结算记录");
        }

        // 数据校验
        if (jiesuan.getLizhiId() == null) {
            return R.error("离职申请ID不能为空");
        }
        if (jiesuan.getLastSalary() == null) {
            return R.error("最后一次应发工资不能为空");
        }

        // 检查离职申请是否存在
        LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(jiesuan.getLizhiId());
        if (lizhi == null) {
            return R.error("离职申请不存在");
        }

        // 普通管理员只能为本部门员工的离职申请新增结算
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权新增结算");
            }
            if (StringUtils.isBlank(lizhi.getBumen())) {
                return R.error("离职申请缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = lizhi.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权为其他部门（" + recordBumen + "）员工的离职申请新增结算，您只能为本部门（" + userBumen + "）员工的离职申请新增结算");
            }
        }

        // 设置默认值
        if (jiesuan.getButieJine() == null) {
            jiesuan.setButieJine(BigDecimal.ZERO);
        }
        if (jiesuan.getKoukuanJine() == null) {
            jiesuan.setKoukuanJine(BigDecimal.ZERO);
        }
        if (StrUtil.isBlank(jiesuan.getShebaoClearStatus())) {
            jiesuan.setShebaoClearStatus("未清算");
        }
        if (StrUtil.isBlank(jiesuan.getGongjijinClearStatus())) {
            jiesuan.setGongjijinClearStatus("未清算");
        }

        // 自动计算最终结算工资
        BigDecimal finalSalary = jiesuan.getLastSalary();
        if (jiesuan.getButieJine() != null) {
            finalSalary = finalSalary.add(jiesuan.getButieJine());
        }
        if (jiesuan.getKoukuanJine() != null) {
            finalSalary = finalSalary.subtract(jiesuan.getKoukuanJine());
        }
        jiesuan.setFinalSalary(finalSalary);

        lizhiJiesuanService.insert(jiesuan);

        return R.ok();
    }

    /**
     * 更新结算记录
     */
    @RequestMapping("/jiesuan/update")
    @Transactional
    public R jiesuanUpdate(@RequestBody LizhiJiesuanEntity jiesuan, HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");

        if (!"管理员".equals(role) && !"普管".equals(role)) {
            return R.error("无权更新结算记录");
        }

        LizhiJiesuanEntity old = lizhiJiesuanService.selectById(jiesuan.getId());
        if (old == null) {
            return R.error("结算记录不存在");
        }

        // 普通管理员只能更新本部门员工的结算记录
        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权更新结算记录");
            }
            if (old.getLizhiId() != null) {
                LizhiShenqingEntity lizhi = lizhiShenqingService.selectById(old.getLizhiId());
                if (lizhi != null && StringUtils.isNotBlank(lizhi.getBumen())) {
                    String userBumen = bumen.trim();
                    String recordBumen = lizhi.getBumen().trim();
                    if (!userBumen.equals(recordBumen)) {
                        return R.error("无权更新其他部门（" + recordBumen + "）的结算记录，您只能更新本部门（" + userBumen + "）的结算记录");
                    }
                }
            }
        }

        // 重新计算最终结算工资
        BigDecimal finalSalary = jiesuan.getLastSalary();
        if (jiesuan.getButieJine() != null) {
            finalSalary = finalSalary.add(jiesuan.getButieJine());
        }
        if (jiesuan.getKoukuanJine() != null) {
            finalSalary = finalSalary.subtract(jiesuan.getKoukuanJine());
        }
        jiesuan.setFinalSalary(finalSalary);

        // 如果社保和公积金都已清算，标记结算完成
        if ("已清算".equals(jiesuan.getShebaoClearStatus()) && "已清算".equals(jiesuan.getGongjijinClearStatus())) {
            jiesuan.setClearDate(new Date());
        }

        lizhiJiesuanService.updateById(jiesuan);

        return R.ok();
    }
}

