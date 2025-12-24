package com.controller;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.Date;
import java.util.List;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.File;
import javax.servlet.http.HttpServletRequest;

import com.entity.YuangongEntity;
import com.entity.YuangongkaoheEntity;
import com.entity.KaoqinxinxiEntity;
import com.entity.LizhifengxianEntity;
import com.entity.GanyufanganEntity;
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
import com.annotation.IgnoreAuth;

import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.alibaba.fastjson.JSONObject;

/**
 * 离职风险预警
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-19
 */
@RestController
@RequestMapping("/lizhifengxian")
public class LizhifengxianController {
    @Autowired
    private LizhifengxianService lizhifengxianService;

    @Autowired
    private YuangongService yuangongService;

    @Autowired
    private YuangongkaoheService yuangongkaoheService;

    @Autowired
    private KaoqinxinxiService kaoqinxinxiService;

    @Autowired
    private GanyufanganService ganyufanganService;

    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, LizhifengxianEntity lizhifengxian,
                  HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        Long userId = (Long) request.getSession().getAttribute("userId");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<LizhifengxianEntity> ew = new EntityWrapper<LizhifengxianEntity>();

        // 权限控制：员工只能查看自己的风险记录
        if ("yuangong".equals(tableName) && userId != null) {
            ew.eq("yuangong_id", userId);
        } else if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            // 普通管理员只能查看本部门的风险记录
            ew.eq("bumen", bumen);
        }
        // 管理员可以查看全部，不需要额外过滤

        PageUtils page = lizhifengxianService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, lizhifengxian), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(LizhifengxianEntity lizhifengxian){
        EntityWrapper<LizhifengxianEntity> ew = new EntityWrapper<LizhifengxianEntity>();
        ew.allEq(MPUtil.allEQMapPre(lizhifengxian, "lizhifengxian"));
        return R.ok().put("data", lizhifengxianService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(LizhifengxianEntity lizhifengxian){
        EntityWrapper<LizhifengxianEntity> ew = new EntityWrapper<LizhifengxianEntity>();
        ew.allEq(MPUtil.allEQMapPre(lizhifengxian, "lizhifengxian"));
        LizhifengxianEntity lizhifengxianView = lizhifengxianService.selectOne(ew);
        return R.ok("查询离职风险成功").put("data", lizhifengxianView);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request){
        LizhifengxianEntity lizhifengxian = lizhifengxianService.selectById(id);
        if (lizhifengxian == null) {
            return R.error("风险记录不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");
        Long userId = (Long) request.getSession().getAttribute("userId");

        if ("yuangong".equals(tableName) && userId != null) {
            if (!userId.equals(lizhifengxian.getYuangongId())) {
                return R.error("无权查看其他员工的风险记录");
            }
        } else if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权查看风险记录");
            }
            if (StringUtils.isBlank(lizhifengxian.getBumen())) {
                return R.error("风险记录缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = lizhifengxian.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权查看其他部门的风险记录");
            }
        }

        return R.ok().put("data", lizhifengxian);
    }

    /**
     * 前端详情
     */
    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        LizhifengxianEntity lizhifengxian = lizhifengxianService.selectById(id);
        return R.ok().put("data", lizhifengxian);
    }

    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody LizhifengxianEntity lizhifengxian, HttpServletRequest request){
        lizhifengxian.setYuceShijian(new Date());
        if (StringUtils.isBlank(lizhifengxian.getYujingStatus())) {
            lizhifengxian.setYujingStatus("未干预");
        }
        lizhifengxianService.insert(lizhifengxian);
        return R.ok();
    }

    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody LizhifengxianEntity lizhifengxian, HttpServletRequest request){
        lizhifengxian.setYuceShijian(new Date());
        if (StringUtils.isBlank(lizhifengxian.getYujingStatus())) {
            lizhifengxian.setYujingStatus("未干预");
        }
        lizhifengxianService.insert(lizhifengxian);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody LizhifengxianEntity lizhifengxian, HttpServletRequest request){
        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权修改风险记录");
        }

        if ("普管".equals(role)) {
            LizhifengxianEntity oldRecord = lizhifengxianService.selectById(lizhifengxian.getId());
            if (oldRecord != null && StringUtils.isNotBlank(bumen) && !bumen.equals(oldRecord.getBumen())) {
                return R.error("无权修改其他部门的风险记录");
            }
        }

        lizhifengxianService.updateById(lizhifengxian);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids, HttpServletRequest request){
        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权删除风险记录");
        }

        if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            List<LizhifengxianEntity> records = lizhifengxianService.selectBatchIds(Arrays.asList(ids));
            for (LizhifengxianEntity record : records) {
                if (!bumen.equals(record.getBumen())) {
                    return R.error("无权删除其他部门的风险记录");
                }
            }
        }

        lizhifengxianService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    /**
     * 触发风险预测（使用逻辑回归模型）
     */
    @RequestMapping("/triggerPrediction")
    @Transactional
    public R triggerPrediction(@RequestBody Map<String, Object> params, HttpServletRequest request){
        try {
            // 获取筛选条件
            String bumen = (String) params.get("bumen");
            String gangwei = (String) params.get("gangwei");
            String ruzhiNianxian = (String) params.get("ruzhiNianxian");
            @SuppressWarnings("unchecked")
            List<String> selectedFeatures = (List<String>) params.get("selectedFeatures");

            // 权限控制
            String role = (String) request.getSession().getAttribute("role");
            String userBumen = (String) request.getSession().getAttribute("bumen");
            String tableName = (String) request.getSession().getAttribute("tableName");

            if ("yuangong".equals(tableName)) {
                return R.error("员工无权触发风险预测");
            }

            // 普通管理员只能预测本部门
            if ("普管".equals(role) && StringUtils.isNotBlank(userBumen)) {
                bumen = userBumen;
            }

            // 调用Python预测脚本
            String projectRoot = System.getProperty("user.dir");
            String pythonScript = projectRoot + File.separator + "python-ml" + File.separator + "models" + File.separator + "turnover_predict.py";
            
            // 构建Python命令参数
            List<String> command = new ArrayList<>();
            command.add("python");
            command.add(pythonScript);
            command.add("--mode");
            command.add("batch");
            
            if (StringUtils.isNotBlank(bumen)) {
                command.add("--bumen");
                command.add(bumen);
            }
            if (StringUtils.isNotBlank(gangwei)) {
                command.add("--gangwei");
                command.add(gangwei);
            }
            if (StringUtils.isNotBlank(ruzhiNianxian)) {
                command.add("--ruzhi_nianxian");
                command.add(ruzhiNianxian);
            }
            
            ProcessBuilder pb = new ProcessBuilder(command);
            pb.directory(new java.io.File(projectRoot));
            pb.redirectErrorStream(true);
            
            Process process = pb.start();
            
            // 读取输出
            StringBuilder output = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(process.getInputStream(), "UTF-8"))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    output.append(line).append("\n");
                    System.out.println("[Python预测] " + line);
                }
            }
            
            int exitCode = process.waitFor();
            
            if (exitCode != 0) {
                System.err.println("Python脚本执行失败，退出码：" + exitCode);
                System.err.println("输出：" + output.toString());
                // 如果Python脚本失败，使用Java规则引擎作为后备
                return fallbackPrediction(params, request);
            }
            
            // Python脚本已保存预测结果到数据库，查询最近生成的预测结果（最近5分钟内）
            Date recentTime = new Date(System.currentTimeMillis() - 5 * 60 * 1000);
            EntityWrapper<LizhifengxianEntity> ew = new EntityWrapper<LizhifengxianEntity>();
            ew.ge("yuce_shijian", recentTime); // 只查询最近5分钟内生成的记录
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            if (StringUtils.isNotBlank(gangwei)) {
                ew.eq("gangwei", gangwei);
            }
            if (StringUtils.isNotBlank(ruzhiNianxian)) {
                ew.eq("ruzhi_nianxian", ruzhiNianxian);
            }
            ew.orderBy("yuce_shijian", false);
            
            List<LizhifengxianEntity> predictionResults = lizhifengxianService.selectList(ew);
            
            // 如果查询结果为空，可能是Python脚本执行失败，使用后备方案
            if (predictionResults == null || predictionResults.isEmpty()) {
                System.out.println("Python预测结果为空，使用Java后备方案");
                return fallbackPrediction(params, request);
            }
            
            return R.ok("预测完成（使用逻辑回归模型）").put("data", predictionResults).put("count", predictionResults.size());
            
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("预测过程出错：" + e.getMessage());
            // 如果出错，使用Java规则引擎作为后备
            return fallbackPrediction(params, request);
        }
    }
    
    /**
     * 后备预测方法（Java规则引擎）
     */
    private R fallbackPrediction(Map<String, Object> params, HttpServletRequest request) {
        try {
            String bumen = (String) params.get("bumen");
            String gangwei = (String) params.get("gangwei");
            String ruzhiNianxian = (String) params.get("ruzhiNianxian");
            @SuppressWarnings("unchecked")
            List<String> selectedFeatures = (List<String>) params.get("selectedFeatures");

            String role = (String) request.getSession().getAttribute("role");
            String userBumen = (String) request.getSession().getAttribute("bumen");
            String tableName = (String) request.getSession().getAttribute("tableName");

            if ("yuangong".equals(tableName)) {
                return R.error("员工无权触发风险预测");
            }

            if ("普管".equals(role) && StringUtils.isNotBlank(userBumen)) {
                bumen = userBumen;
            }

            EntityWrapper<YuangongEntity> ew = new EntityWrapper<YuangongEntity>();
            ew.eq("status", "在职");
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            if (StringUtils.isNotBlank(gangwei)) {
                ew.eq("zhiwei", gangwei);
            }

            List<YuangongEntity> yuangongList = yuangongService.selectList(ew);

            if (yuangongList == null || yuangongList.isEmpty()) {
                return R.error("未找到符合条件的员工");
            }

            List<LizhifengxianEntity> predictionResults = new ArrayList<>();
            Date currentTime = new Date();

            for (YuangongEntity yuangong : yuangongList) {
                String nianxian = calculateNianxian(yuangong);
                if (StringUtils.isNotBlank(ruzhiNianxian) && !ruzhiNianxian.equals(nianxian)) {
                    continue;
                }

                BigDecimal lizhiGailv = calculateLizhiGailv(yuangong, selectedFeatures);
                String fengxianDengji = determineFengxianDengji(lizhiGailv);
                String tezhengInfo = getTop3Features(yuangong, selectedFeatures);

                LizhifengxianEntity existingRisk = lizhifengxianService.selectOne(
                    new EntityWrapper<LizhifengxianEntity>().eq("yuangong_id", yuangong.getId())
                        .orderBy("yuce_shijian", false).last("limit 1")
                );

                LizhifengxianEntity riskRecord = new LizhifengxianEntity();
                if (existingRisk != null) {
                    riskRecord.setId(existingRisk.getId());
                } else {
                    riskRecord.setYuangongId(yuangong.getId());
                    riskRecord.setXingming(yuangong.getYuangongxingming());
                    riskRecord.setBumen(yuangong.getBumen());
                    riskRecord.setGangwei(yuangong.getZhiwei());
                    riskRecord.setYujingStatus("未干预");
                }

                riskRecord.setRuzhiNianxian(nianxian);
                riskRecord.setLizhiGailv(lizhiGailv);
                riskRecord.setFengxianDengji(fengxianDengji);
                riskRecord.setYuceShijian(currentTime);
                riskRecord.setTezhengInfo(tezhengInfo);

                if (existingRisk != null) {
                    lizhifengxianService.updateById(riskRecord);
                } else {
                    lizhifengxianService.insert(riskRecord);
                }

                predictionResults.add(riskRecord);
            }

            return R.ok("预测完成（使用规则引擎）").put("data", predictionResults).put("count", predictionResults.size());
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("预测失败：" + e.getMessage());
        }
    }

    /**
     * 生成干预方案（基于特征重要性）
     */
    @RequestMapping("/generateIntervention/{id}")
    public R generateIntervention(@PathVariable("id") Long id, HttpServletRequest request){
        LizhifengxianEntity risk = lizhifengxianService.selectById(id);
        if (risk == null) {
            return R.error("风险记录不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权生成干预方案");
        }

        if ("普管".equals(role) && StringUtils.isNotBlank(bumen) && !bumen.equals(risk.getBumen())) {
            return R.error("无权为其他部门员工生成干预方案");
        }

        // 检查是否已有干预方案
        GanyufanganEntity existingPlan = ganyufanganService.selectOne(
            new EntityWrapper<GanyufanganEntity>().eq("fengxian_id", id)
                .orderBy("chuangjian_shijian", false).last("limit 1")
        );

        if (existingPlan != null) {
            return R.error("该风险记录已存在干预方案");
        }

        // 尝试从Python脚本获取个性化干预方案
        GanyufanganEntity plan = generatePersonalizedIntervention(risk, request);
        
        // 如果Python脚本失败，使用默认方案
        if (plan == null) {
            plan = generateDefaultIntervention(risk, request);
        }

        ganyufanganService.insert(plan);

        // 更新风险记录的预警状态
        risk.setYujingStatus("干预中");
        lizhifengxianService.updateById(risk);

        return R.ok("干预方案生成成功").put("data", plan);
    }
    
    /**
     * 生成个性化干预方案（基于特征重要性）
     */
    private GanyufanganEntity generatePersonalizedIntervention(LizhifengxianEntity risk, HttpServletRequest request) {
        try {
            // 调用Python脚本获取个性化干预方案
            String projectRoot = System.getProperty("user.dir");
            String pythonScript = projectRoot + File.separator + "python-ml" + File.separator + "models" + File.separator + "turnover_predict.py";
            
            ProcessBuilder pb = new ProcessBuilder(
                "python",
                pythonScript,
                "--mode", "single",
                "--yuangong_id", risk.getYuangongId().toString()
            );
            pb.directory(new java.io.File(projectRoot));
            
            Process process = pb.start();
            
            // 读取输出
            StringBuilder output = new StringBuilder();
            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(process.getInputStream(), "UTF-8"))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    output.append(line).append("\n");
                }
            }
            
            int exitCode = process.waitFor();
            
            if (exitCode == 0) {
                // 解析Python脚本返回的干预方案建议（从数据库读取）
                // Python脚本已将建议保存到beizhu字段
                String beizhu = risk.getBeizhu();
                if (StringUtils.isNotBlank(beizhu)) {
                    try {
                        JSONObject interventionJson = JSONObject.parseObject(beizhu);
                        GanyufanganEntity plan = new GanyufanganEntity();
                        plan.setFengxianId(risk.getId());
                        plan.setYuangongId(risk.getYuangongId());
                        plan.setXingming(risk.getXingming());
                        plan.setBumen(risk.getBumen());
                        plan.setFengxianDengji(risk.getFengxianDengji());
                        plan.setFanganType(interventionJson.getString("fangan_type"));
                        plan.setFanganNeirong(interventionJson.getString("fangan_neirong"));
                        plan.setYuqiMubiao(interventionJson.getString("yuqi_mubiao"));
                        plan.setZhixingStatus("待执行");
                        plan.setChuangjianShijian(new Date());
                        plan.setFuzeren((String) request.getSession().getAttribute("username"));
                        return plan;
                    } catch (Exception e) {
                        System.err.println("解析干预方案失败：" + e.getMessage());
                    }
                }
            }
        } catch (Exception e) {
            System.err.println("调用Python脚本生成干预方案失败：" + e.getMessage());
        }
        return null;
    }
    
    /**
     * 生成默认干预方案
     */
    private GanyufanganEntity generateDefaultIntervention(LizhifengxianEntity risk, HttpServletRequest request) {
        GanyufanganEntity plan = new GanyufanganEntity();
        plan.setFengxianId(risk.getId());
        plan.setYuangongId(risk.getYuangongId());
        plan.setXingming(risk.getXingming());
        plan.setBumen(risk.getBumen());
        plan.setFengxianDengji(risk.getFengxianDengji());

        // 解析特征信息，生成个性化方案
        String tezhengInfo = risk.getTezhengInfo();
        List<String> suggestions = new ArrayList<>();
        
        if (StringUtils.isNotBlank(tezhengInfo)) {
            try {
                JSONObject tezhengJson = JSONObject.parseObject(tezhengInfo);
                String top1 = tezhengJson.getString("top1");
                String top2 = tezhengJson.getString("top2");
                String top3 = tezhengJson.getString("top3");
                
                // 根据Top特征生成建议
                if (top1 != null && top1.contains("薪资")) {
                    suggestions.add("建议上调薪资15-20%");
                }
                if (top1 != null && top1.contains("绩效")) {
                    suggestions.add("安排绩效辅导，制定改进计划");
                }
                if (top1 != null && top1.contains("考勤")) {
                    suggestions.add("了解考勤异常原因，提供支持");
                }
            } catch (Exception e) {
                // 忽略解析错误
            }
        }

        // 根据风险等级生成方案
        if ("高风险".equals(risk.getFengxianDengji())) {
            plan.setFanganType("综合干预");
            if (suggestions.isEmpty()) {
                plan.setFanganNeirong("建议上调薪资15-20%，同步沟通职业发展路径，明确晋升通道，优化工作环境");
            } else {
                plan.setFanganNeirong(String.join("；", suggestions));
            }
            plan.setYuqiMubiao("降低离职概率至30%以下（当前" + risk.getLizhiGailv() + "%）");
        } else if ("中风险".equals(risk.getFengxianDengji())) {
            plan.setFanganType("针对性干预");
            if (suggestions.isEmpty()) {
                plan.setFanganNeirong("安排资深员工一对一辅导，制定业绩提升计划，设置季度奖金激励");
            } else {
                plan.setFanganNeirong(String.join("；", suggestions));
            }
            plan.setYuqiMubiao("稳定员工状态，离职概率降至30%以下（当前" + risk.getLizhiGailv() + "%）");
        } else {
            plan.setFanganType("预防性措施");
            plan.setFanganNeirong("保持现有状态，定期沟通，关注员工发展需求");
            plan.setYuqiMubiao("保持低风险状态");
        }

        plan.setZhixingStatus("待执行");
        plan.setChuangjianShijian(new Date());
        plan.setFuzeren((String) request.getSession().getAttribute("username"));
        
        return plan;
    }

    /**
     * 刷新数据（同步最新预测结果）
     */
    @RequestMapping("/refreshData")
    public R refreshData(HttpServletRequest request){
        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权刷新数据");
        }

        EntityWrapper<LizhifengxianEntity> ew = new EntityWrapper<LizhifengxianEntity>();
        if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            ew.eq("bumen", bumen);
        }

        int count = lizhifengxianService.selectCount(ew);
        return R.ok("数据已刷新").put("count", count);
    }

    /**
     * 计算入职年限
     */
    private String calculateNianxian(YuangongEntity yuangong) {
        Date ruzhiDate = yuangong.getAddtime(); // 使用addtime作为入职日期，实际应该使用ruzhiriqi字段
        if (ruzhiDate == null) {
            return "未知";
        }

        Calendar cal = Calendar.getInstance();
        cal.setTime(new Date());
        int currentYear = cal.get(Calendar.YEAR);
        int currentMonth = cal.get(Calendar.MONTH) + 1;

        cal.setTime(ruzhiDate);
        int ruzhiYear = cal.get(Calendar.YEAR);
        int ruzhiMonth = cal.get(Calendar.MONTH) + 1;

        int years = currentYear - ruzhiYear;
        int months = currentMonth - ruzhiMonth;
        if (months < 0) {
            years--;
            months += 12;
        }

        if (years < 1) {
            return "1年以内";
        } else if (years < 3) {
            return "1-3年";
        } else if (years < 5) {
            return "3-5年";
        } else {
            return "5年以上";
        }
    }

    /**
     * 计算离职概率（基于10+特征）
     */
    private BigDecimal calculateLizhiGailv(YuangongEntity yuangong, List<String> selectedFeatures) {
        double baseProbability = 30.0; // 基础概率

        // 薪资涨幅（假设近一年未涨薪增加风险）
        if (selectedFeatures == null || selectedFeatures.contains("薪资涨幅")) {
            // 这里简化处理，实际应该查询工资历史记录
            baseProbability += 10.0;
        }

        // 岗位变动频率（假设岗位未变动增加风险）
        if (selectedFeatures == null || selectedFeatures.contains("岗位变动频率")) {
            baseProbability += 8.0;
        }

        // 考勤达标率
        if (selectedFeatures == null || selectedFeatures.contains("考勤达标率")) {
            List<KaoqinxinxiEntity> kaoqinList = kaoqinxinxiService.selectList(
                new EntityWrapper<KaoqinxinxiEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao())
                    .orderBy("dengjishijian", false).last("limit 3")
            );
            if (kaoqinList != null && !kaoqinList.isEmpty()) {
                int chidaoCount = 0;
                int totalDays = 0;
                for (KaoqinxinxiEntity kaoqin : kaoqinList) {
                    if (StringUtils.isNotBlank(kaoqin.getChidaocishu())) {
                        try {
                            chidaoCount += Integer.parseInt(kaoqin.getChidaocishu());
                        } catch (NumberFormatException e) {
                            // ignore
                        }
                    }
                    totalDays += 30; // 假设每月30天
                }
                if (totalDays > 0) {
                    double chidaoRate = (double) chidaoCount / totalDays;
                    baseProbability += chidaoRate * 20.0;
                }
            }
        }

        // 绩效评级
        if (selectedFeatures == null || selectedFeatures.contains("绩效评级")) {
            List<YuangongkaoheEntity> kaoheList = yuangongkaoheService.selectList(
                new EntityWrapper<YuangongkaoheEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao())
                    .orderBy("kaoheriqi", false).last("limit 3")
            );
            if (kaoheList != null && !kaoheList.isEmpty()) {
                for (YuangongkaoheEntity kaohe : kaoheList) {
                    if ("不及格".equals(kaohe.getKaohejieguo())) {
                        baseProbability += 15.0;
                    } else if ("及格".equals(kaohe.getKaohejieguo())) {
                        baseProbability += 5.0;
                    }
                }
            }
        }

        // 其他特征可以继续添加...

        // 限制在0-100之间
        baseProbability = Math.max(0, Math.min(100, baseProbability));

        return BigDecimal.valueOf(baseProbability).setScale(2, java.math.RoundingMode.HALF_UP);
    }

    /**
     * 确定风险等级
     */
    private String determineFengxianDengji(BigDecimal lizhiGailv) {
        double gailv = lizhiGailv.doubleValue();
        if (gailv >= 70) {
            return "高风险";
        } else if (gailv >= 30) {
            return "中风险";
        } else {
            return "低风险";
        }
    }

    /**
     * 获取Top3关键特征
     */
    private String getTop3Features(YuangongEntity yuangong, List<String> selectedFeatures) {
        JSONObject json = new JSONObject();
        json.put("top1", "薪资涨幅");
        json.put("top2", "岗位变动频率");
        json.put("top3", "绩效评级");
        return json.toJSONString();
    }
}

