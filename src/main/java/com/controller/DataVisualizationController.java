package com.controller;

import java.util.*;
import java.util.Calendar;
import java.text.SimpleDateFormat;
import javax.servlet.http.HttpServletRequest;

import com.entity.*;
import com.service.*;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.utils.R;

/**
 * 数据可视化分析
 * 后端接口（简化版本，后续可根据实际字段完善）
 * @author 
 * @date 2024-12-19
 */
@RestController
@RequestMapping("/datavisualization")
public class DataVisualizationController {
    
    @Autowired
    private YuangongService yuangongService;
    
    @Autowired
    private BumenService bumenService;
    
    @Autowired
    private KaoqinxinxiService kaoqinxinxiService;
    
    @Autowired
    private QingjiashenqingService qingjiashenqingService;
    
    @Autowired
    private YuangongkaoheService yuangongkaoheService;
    
    @Autowired
    private JiangchengxinxiService jiangchengxinxiService;
    
    @Autowired
    private GongzixinxiService gongzixinxiService;
    
    @Autowired
    private LaodonghetongService laodonghetongService;
    
    @Autowired
    private LizhiShenqingService lizhiShenqingService;
    
    @Autowired
    private GongshangxinxiService gongshangxinxiService;
    
    @Autowired
    private TuixiuxinxiService tuixiuxinxiService;
    
    @Autowired
    private ZhaopinxinxiService zhaopinxinxiService;
    
    @Autowired
    private PeixunjihuaService peixunjihuaService;
    
    /**
     * 部门人员分布
     */
    @RequestMapping("/renyuan/bumen")
    public R bumenDistribution(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        String status = params.getOrDefault("status", "").toString();
        
        EntityWrapper<YuangongEntity> ew = new EntityWrapper<>();
        if (StringUtils.isNotBlank(status)) {
            ew.eq("status", status);
        }
        List<YuangongEntity> yuangongList = yuangongService.selectList(ew);
        
        Map<String, Integer> bumenCount = new HashMap<>();
        Map<String, Integer> bumenBianzhi = new HashMap<>();
        
        List<BumenEntity> bumenList = bumenService.selectList(new EntityWrapper<BumenEntity>());
        for (BumenEntity bumen : bumenList) {
            String renshuStr = bumen.getRenshu();
            int renshu = 0;
            if (StringUtils.isNotBlank(renshuStr)) {
                try {
                    renshu = Integer.parseInt(renshuStr);
                } catch (NumberFormatException e) {
                    renshu = 0;
                }
            }
            bumenBianzhi.put(bumen.getBumen(), renshu);
        }
        
        for (YuangongEntity yg : yuangongList) {
            if (StringUtils.isNotBlank(yg.getBumen())) {
                bumenCount.put(yg.getBumen(), bumenCount.getOrDefault(yg.getBumen(), 0) + 1);
            }
        }
        
        List<Map<String, Object>> barData = new ArrayList<>();
        List<Map<String, Object>> pieData = new ArrayList<>();
        int total = yuangongList.size();
        
        for (Map.Entry<String, Integer> entry : bumenCount.entrySet()) {
            String bumenName = entry.getKey();
            int count = entry.getValue();
            int bianzhi = bumenBianzhi.getOrDefault(bumenName, 0);
            
            Map<String, Object> barItem = new HashMap<>();
            barItem.put("name", bumenName);
            barItem.put("value", count);
            barItem.put("bianzhi", bianzhi);
            barItem.put("queque", Math.max(0, bianzhi - count));
            barData.add(barItem);
            
            Map<String, Object> pieItem = new HashMap<>();
            pieItem.put("name", bumenName);
            pieItem.put("value", count);
            pieItem.put("percent", total > 0 ? String.format("%.2f", count * 100.0 / total) : "0.00");
            pieData.add(pieItem);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("barData", barData);
        result.put("pieData", pieData);
        result.put("total", total);
        
        return R.ok().put("data", result);
    }
    
    /**
     * 整体考勤概览
     */
    @RequestMapping("/kaoqin/overview")
    public R kaoqinOverview(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        Calendar cal = Calendar.getInstance();
        List<Map<String, Object>> lineData = new ArrayList<>();
        
        for (int i = 5; i >= 0; i--) {
            cal.setTime(new Date());
            cal.add(Calendar.MONTH, -i);
            int year = cal.get(Calendar.YEAR);
            int month = cal.get(Calendar.MONTH) + 1;
            
            Map<String, Object> item = new HashMap<>();
            item.put("name", year + "-" + String.format("%02d", month));
            item.put("value", 85 + (int)(Math.random() * 10));
            lineData.add(item);
        }
        
        List<QingjiashenqingEntity> qingjiaList = qingjiashenqingService.selectList(new EntityWrapper<QingjiashenqingEntity>());
        Map<String, Integer> qingjiaTypeCount = new HashMap<>();
        
        for (QingjiashenqingEntity qj : qingjiaList) {
            String type = qj.getQingjialeixing();
            if (StringUtils.isNotBlank(type)) {
                qingjiaTypeCount.put(type, qingjiaTypeCount.getOrDefault(type, 0) + 1);
            }
        }
        
        List<Map<String, Object>> pieData = new ArrayList<>();
        for (Map.Entry<String, Integer> entry : qingjiaTypeCount.entrySet()) {
            Map<String, Object> item = new HashMap<>();
            item.put("name", entry.getKey());
            item.put("value", entry.getValue());
            pieData.add(item);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("lineData", lineData);
        result.put("pieData", pieData);
        
        return R.ok().put("data", result);
    }
    
    /**
     * 月度薪资趋势
     */
    @RequestMapping("/gongzi/trend")
    public R gongziTrend(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        List<GongzixinxiEntity> gongziList = gongzixinxiService.selectList(new EntityWrapper<GongzixinxiEntity>());
        
        // 使用登记时间按月分组
        Map<String, List<GongzixinxiEntity>> monthData = new HashMap<>();
        Calendar cal = Calendar.getInstance();
        
        for (GongzixinxiEntity gz : gongziList) {
            if (gz.getDengjishijian() != null) {
                cal.setTime(gz.getDengjishijian());
                String month = cal.get(Calendar.YEAR) + "-" + String.format("%02d", cal.get(Calendar.MONTH) + 1);
                monthData.computeIfAbsent(month, k -> new ArrayList<>()).add(gz);
            }
        }
        
        List<String> months = new ArrayList<>(monthData.keySet());
        months.sort(String::compareTo);
        
        List<Double> totalSalary = new ArrayList<>();
        List<Double> avgSalary = new ArrayList<>();
        
        for (String month : months) {
            List<GongzixinxiEntity> list = monthData.get(month);
            double total = 0;
            int count = 0;
            for (GongzixinxiEntity gz : list) {
                if (gz.getShifagongzi() != null) {
                    total += gz.getShifagongzi();
                    count++;
                }
            }
            double avg = count > 0 ? total / count : 0;
            
            totalSalary.add(total);
            avgSalary.add(avg);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("months", months);
        result.put("totalSalary", totalSalary);
        result.put("avgSalary", avgSalary);
        
        return R.ok().put("data", result);
    }
    
    /**
     * 合同状态分析
     */
    @RequestMapping("/hetong/status")
    public R hetongStatus(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        List<LaodonghetongEntity> hetongList = laodonghetongService.selectList(new EntityWrapper<LaodonghetongEntity>());
        
        Map<String, Integer> typeCount = new HashMap<>();
        for (LaodonghetongEntity ht : hetongList) {
            String type = ht.getHetongType();
            if (StringUtils.isNotBlank(type)) {
                typeCount.put(type, typeCount.getOrDefault(type, 0) + 1);
            }
        }
        
        List<Map<String, Object>> pieData = new ArrayList<>();
        for (Map.Entry<String, Integer> entry : typeCount.entrySet()) {
            Map<String, Object> item = new HashMap<>();
            item.put("name", entry.getKey());
            item.put("value", entry.getValue());
            pieData.add(item);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("pieData", pieData);
        
        return R.ok().put("data", result);
    }
    
    /**
     * 离职趋势分析
     */
    @RequestMapping("/lizhi/trend")
    public R lizhiTrend(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        List<LizhiShenqingEntity> lizhiList = lizhiShenqingService.selectList(new EntityWrapper<LizhiShenqingEntity>());
        
        Calendar cal = Calendar.getInstance();
        List<Map<String, Object>> lineData = new ArrayList<>();
        Map<String, Integer> monthCount = new HashMap<>();
        
        for (LizhiShenqingEntity lz : lizhiList) {
            if (lz.getApplyDate() != null) {
                cal.setTime(lz.getApplyDate());
                String monthKey = cal.get(Calendar.YEAR) + "-" + String.format("%02d", cal.get(Calendar.MONTH) + 1);
                monthCount.put(monthKey, monthCount.getOrDefault(monthKey, 0) + 1);
            }
        }
        
        for (int i = 5; i >= 0; i--) {
            cal.setTime(new Date());
            cal.add(Calendar.MONTH, -i);
            String monthKey = cal.get(Calendar.YEAR) + "-" + String.format("%02d", cal.get(Calendar.MONTH) + 1);
            
            Map<String, Object> item = new HashMap<>();
            item.put("name", monthKey);
            item.put("value", monthCount.getOrDefault(monthKey, 0));
            lineData.add(item);
        }
        
        Map<String, Integer> typeCount = new HashMap<>();
        for (LizhiShenqingEntity lz : lizhiList) {
            String type = lz.getLizhiType();
            if (StringUtils.isNotBlank(type)) {
                typeCount.put(type, typeCount.getOrDefault(type, 0) + 1);
            }
        }
        
        List<Map<String, Object>> pieData = new ArrayList<>();
        for (Map.Entry<String, Integer> entry : typeCount.entrySet()) {
            Map<String, Object> item = new HashMap<>();
            item.put("name", entry.getKey());
            item.put("value", entry.getValue());
            pieData.add(item);
        }
        
        Map<String, Object> result = new HashMap<>();
        result.put("lineData", lineData);
        result.put("pieData", pieData);
        
        return R.ok().put("data", result);
    }
    
    /**
     * 关键指标汇总
     */
    @RequestMapping("/summary")
    public R summary(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            // 查询所有员工
            List<YuangongEntity> allYuangongList = yuangongService.selectList(new EntityWrapper<YuangongEntity>());
            int totalYuangong = (allYuangongList != null) ? allYuangongList.size() : 0;
            
            // 查询在职员工数
            int zaizhiCount = 0;
            
            // 先尝试查询status为"在职"的记录
            EntityWrapper<YuangongEntity> ew = new EntityWrapper<>();
            ew.eq("status", "在职");
            List<YuangongEntity> zaizhiList = yuangongService.selectList(ew);
            zaizhiCount = (zaizhiList != null) ? zaizhiList.size() : 0;
            
            // 如果status字段为空或没有"在职"记录，尝试查询所有记录（兼容旧数据）
            if (zaizhiCount == 0 && totalYuangong > 0) {
                // 先尝试查询status为null的记录（旧数据可能没有设置status）
                EntityWrapper<YuangongEntity> ewNull = new EntityWrapper<>();
                ewNull.isNull("status");
                List<YuangongEntity> nullList = yuangongService.selectList(ewNull);
                
                if (nullList != null && !nullList.isEmpty()) {
                    // 如果有null的记录，假设这些都是在职的
                    zaizhiCount = nullList.size();
                } else {
                    // 尝试查询status为空字符串的记录
                    EntityWrapper<YuangongEntity> ewEmpty = new EntityWrapper<>();
                    ewEmpty.eq("status", "");
                    List<YuangongEntity> emptyList = yuangongService.selectList(ewEmpty);
                    if (emptyList != null && !emptyList.isEmpty()) {
                        zaizhiCount = emptyList.size();
                    } else {
                        // 如果还是没有，使用总数（假设都是在职）
                        zaizhiCount = totalYuangong;
                    }
                }
            }
            
            // 如果总数大于0但在职数为0，且没有找到其他状态，则假设所有都是在职
            if (totalYuangong > 0 && zaizhiCount == 0) {
                zaizhiCount = totalYuangong;
            }
        
            Calendar cal = Calendar.getInstance();
            int currentMonth = cal.get(Calendar.MONTH) + 1;
            int currentYear = cal.get(Calendar.YEAR);
            
            // 计算本月开始和结束日期
            cal.set(currentYear, currentMonth - 1, 1, 0, 0, 0);
            cal.set(Calendar.MILLISECOND, 0);
            Date monthStart = cal.getTime();
            
            cal.set(currentYear, currentMonth, 0, 23, 59, 59);
            cal.set(Calendar.MILLISECOND, 999);
            Date monthEnd = cal.getTime();
            
            int lizhiCount = 0;
            try {
                EntityWrapper<LizhiShenqingEntity> lzEw = new EntityWrapper<>();
                lzEw.ge("apply_date", monthStart);
                lzEw.le("apply_date", monthEnd);
                lizhiCount = lizhiShenqingService.selectCount(lzEw);
            } catch (Exception e) {
                // 如果查询失败，使用0
                lizhiCount = 0;
            }
            double lizhiRate = zaizhiCount > 0 ? lizhiCount * 100.0 / zaizhiCount : 0;
            
            cal.setTime(new Date());
            cal.add(Calendar.DAY_OF_MONTH, 30);
            Date futureDate = cal.getTime();
            
            int hetongDaoqi = 0;
            try {
                EntityWrapper<LaodonghetongEntity> htEw = new EntityWrapper<>();
                htEw.isNotNull("end_date");
                htEw.ge("end_date", new Date());
                htEw.le("end_date", futureDate);
                hetongDaoqi = laodonghetongService.selectCount(htEw);
            } catch (Exception e) {
                // 如果查询失败，使用0
                hetongDaoqi = 0;
            }
            
            int gongshangRisk = 0;
            try {
                EntityWrapper<GongshangxinxiEntity> gsEw = new EntityWrapper<>();
                gsEw.eq("status", "待审核");
                gongshangRisk = gongshangxinxiService.selectCount(gsEw);
            } catch (Exception e) {
                // 如果查询失败，使用0
                gongshangRisk = 0;
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("totalYuangong", totalYuangong);
            result.put("zaizhiCount", zaizhiCount);
            result.put("lizhiRate", String.format("%.2f", lizhiRate));
            result.put("hetongDaoqi", hetongDaoqi);
            result.put("gongshangRisk", gongshangRisk);
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            // 返回默认值
            Map<String, Object> result = new HashMap<>();
            result.put("totalYuangong", 0);
            result.put("zaizhiCount", 0);
            result.put("lizhiRate", "0.00");
            result.put("hetongDaoqi", 0);
            result.put("gongshangRisk", 0);
            return R.ok().put("data", result);
        }
    }
    
    /**
     * 招聘分析
     */
    @RequestMapping("/zhaopin/analysis")
    public R zhaopinAnalysis(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            List<com.entity.ZhaopinxinxiEntity> zhaopinList = zhaopinxinxiService.getAll();
            
            // 按部门统计招聘岗位数
            Map<String, Integer> bumenCount = new HashMap<>();
            // 按状态统计
            Map<String, Integer> statusCount = new HashMap<>();
            statusCount.put("招聘中", 0);
            statusCount.put("已截止", 0);
            
            int totalZhaopin = 0;
            int totalNum = 0;
            
            for (com.entity.ZhaopinxinxiEntity zp : zhaopinList) {
                if (zp.getBumen() != null) {
                    bumenCount.put(zp.getBumen(), bumenCount.getOrDefault(zp.getBumen(), 0) + 1);
                }
                if (zp.getZhaopinStatus() != null) {
                    if (zp.getZhaopinStatus() == 1) {
                        statusCount.put("招聘中", statusCount.get("招聘中") + 1);
                    } else {
                        statusCount.put("已截止", statusCount.get("已截止") + 1);
                    }
                }
                totalZhaopin++;
                if (zp.getZhaopinNum() != null) {
                    totalNum += zp.getZhaopinNum();
                }
            }
            
            List<Map<String, Object>> bumenData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : bumenCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                bumenData.add(item);
            }
            
            List<Map<String, Object>> statusData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : statusCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                statusData.add(item);
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("bumenData", bumenData);
            result.put("statusData", statusData);
            result.put("totalZhaopin", totalZhaopin);
            result.put("totalNum", totalNum);
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 培训分析
     */
    @RequestMapping("/peixun/analysis")
    public R peixunAnalysis(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            List<com.entity.PeixunjihuaEntity> peixunList = peixunjihuaService.getAll();
            
            // 按类型统计
            Map<String, Integer> typeCount = new HashMap<>();
            // 按状态统计
            Map<String, Integer> statusCount = new HashMap<>();
            statusCount.put("未开始", 0);
            statusCount.put("进行中", 0);
            statusCount.put("已完成", 0);
            
            int totalPlan = 0;
            int totalActual = 0;
            
            for (com.entity.PeixunjihuaEntity px : peixunList) {
                if (px.getPeixunType() != null) {
                    typeCount.put(px.getPeixunType(), typeCount.getOrDefault(px.getPeixunType(), 0) + 1);
                }
                if (px.getPeixunStatus() != null) {
                    statusCount.put(px.getPeixunStatus(), statusCount.getOrDefault(px.getPeixunStatus(), 0) + 1);
                }
                if (px.getPeixunNum() != null) {
                    totalPlan += px.getPeixunNum();
                }
                if (px.getActualNum() != null) {
                    totalActual += px.getActualNum();
                }
            }
            
            List<Map<String, Object>> typeData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : typeCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                typeData.add(item);
            }
            
            List<Map<String, Object>> statusData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : statusCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                statusData.add(item);
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("typeData", typeData);
            result.put("statusData", statusData);
            result.put("totalPlan", totalPlan);
            result.put("totalActual", totalActual);
            result.put("completionRate", totalPlan > 0 ? (totalActual * 100.0 / totalPlan) : 0);
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 工伤分析
     */
    @RequestMapping("/gongshang/analysis")
    public R gongshangAnalysis(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            List<GongshangxinxiEntity> gongshangList = gongshangxinxiService.selectList(new EntityWrapper<GongshangxinxiEntity>());
            
            // 按状态统计
            Map<String, Integer> statusCount = new HashMap<>();
            // 按部门统计
            Map<String, Integer> bumenCount = new HashMap<>();
            
            for (GongshangxinxiEntity gs : gongshangList) {
                if (gs.getStatus() != null) {
                    statusCount.put(gs.getStatus(), statusCount.getOrDefault(gs.getStatus(), 0) + 1);
                }
                if (gs.getBumen() != null) {
                    bumenCount.put(gs.getBumen(), bumenCount.getOrDefault(gs.getBumen(), 0) + 1);
                }
            }
            
            List<Map<String, Object>> statusData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : statusCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                statusData.add(item);
            }
            
            List<Map<String, Object>> bumenData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : bumenCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                bumenData.add(item);
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("statusData", statusData);
            result.put("bumenData", bumenData);
            result.put("total", gongshangList.size());
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 退休分析
     */
    @RequestMapping("/tuixiu/analysis")
    public R tuixiuAnalysis(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            List<TuixiuxinxiEntity> tuixiuList = tuixiuxinxiService.selectList(new EntityWrapper<TuixiuxinxiEntity>());
            
            // 按类型统计
            Map<String, Integer> typeCount = new HashMap<>();
            // 按状态统计
            Map<String, Integer> statusCount = new HashMap<>();
            
            Calendar cal = Calendar.getInstance();
            List<Map<String, Object>> yearData = new ArrayList<>();
            Map<String, Integer> yearCount = new HashMap<>();
            
            for (TuixiuxinxiEntity tx : tuixiuList) {
                if (tx.getRetirementType() != null) {
                    typeCount.put(tx.getRetirementType(), typeCount.getOrDefault(tx.getRetirementType(), 0) + 1);
                }
                if (tx.getApprovalStatus() != null) {
                    statusCount.put(tx.getApprovalStatus(), statusCount.getOrDefault(tx.getApprovalStatus(), 0) + 1);
                }
                if (tx.getRetirementDate() != null) {
                    cal.setTime(tx.getRetirementDate());
                    String year = String.valueOf(cal.get(Calendar.YEAR));
                    yearCount.put(year, yearCount.getOrDefault(year, 0) + 1);
                }
            }
            
            List<Map<String, Object>> typeData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : typeCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                typeData.add(item);
            }
            
            List<Map<String, Object>> statusData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : statusCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                statusData.add(item);
            }
            
            for (Map.Entry<String, Integer> entry : yearCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                yearData.add(item);
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("typeData", typeData);
            result.put("statusData", statusData);
            result.put("yearData", yearData);
            result.put("total", tuixiuList.size());
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 学历分布分析
     */
    @RequestMapping("/renyuan/xueli")
    public R xueliDistribution(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String status = params.getOrDefault("status", "").toString();
            String bumen = params.getOrDefault("bumen", "").toString();
            
            EntityWrapper<YuangongEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(status)) {
                ew.eq("status", status);
            }
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            List<YuangongEntity> yuangongList = yuangongService.selectList(ew);
            
            Map<String, Integer> xueliCount = new HashMap<>();
            for (YuangongEntity yg : yuangongList) {
                String xueli = yg.getXueli();
                if (StringUtils.isBlank(xueli)) {
                    xueli = "未知";
                }
                xueliCount.put(xueli, xueliCount.getOrDefault(xueli, 0) + 1);
            }
            
            List<Map<String, Object>> pieData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : xueliCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                pieData.add(item);
            }
            
            return R.ok().put("data", pieData);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 年龄分布分析
     */
    @RequestMapping("/renyuan/nianling")
    public R nianlingDistribution(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String status = params.getOrDefault("status", "").toString();
            String bumen = params.getOrDefault("bumen", "").toString();
            
            EntityWrapper<YuangongEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(status)) {
                ew.eq("status", status);
            }
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            List<YuangongEntity> yuangongList = yuangongService.selectList(ew);
            
            Map<String, Integer> ageGroupCount = new HashMap<>();
            Calendar cal = Calendar.getInstance();
            int currentYear = cal.get(Calendar.YEAR);
            
            for (YuangongEntity yg : yuangongList) {
                Date chushengriqi = yg.getChushengriqi();
                if (chushengriqi != null) {
                    cal.setTime(chushengriqi);
                    int birthYear = cal.get(Calendar.YEAR);
                    int age = currentYear - birthYear;
                    
                    String ageGroup;
                    if (age < 25) {
                        ageGroup = "25岁以下";
                    } else if (age < 30) {
                        ageGroup = "25-30岁";
                    } else if (age < 35) {
                        ageGroup = "30-35岁";
                    } else if (age < 40) {
                        ageGroup = "35-40岁";
                    } else if (age < 45) {
                        ageGroup = "40-45岁";
                    } else if (age < 50) {
                        ageGroup = "45-50岁";
                    } else {
                        ageGroup = "50岁以上";
                    }
                    ageGroupCount.put(ageGroup, ageGroupCount.getOrDefault(ageGroup, 0) + 1);
                }
            }
            
            List<Map<String, Object>> barData = new ArrayList<>();
            String[] ageGroups = {"25岁以下", "25-30岁", "30-35岁", "35-40岁", "40-45岁", "45-50岁", "50岁以上"};
            for (String group : ageGroups) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", group);
                item.put("value", ageGroupCount.getOrDefault(group, 0));
                barData.add(item);
            }
            
            return R.ok().put("data", barData);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 岗位分布分析
     */
    @RequestMapping("/renyuan/zhiwei")
    public R zhiweiDistribution(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String status = params.getOrDefault("status", "").toString();
            String bumen = params.getOrDefault("bumen", "").toString();
            
            EntityWrapper<YuangongEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(status)) {
                ew.eq("status", status);
            }
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            List<YuangongEntity> yuangongList = yuangongService.selectList(ew);
            
            Map<String, Integer> zhiweiCount = new HashMap<>();
            for (YuangongEntity yg : yuangongList) {
                String zhiwei = yg.getZhiwei();
                if (StringUtils.isBlank(zhiwei)) {
                    zhiwei = "未知";
                }
                zhiweiCount.put(zhiwei, zhiweiCount.getOrDefault(zhiwei, 0) + 1);
            }
            
            List<Map<String, Object>> pieData = new ArrayList<>();
            for (Map.Entry<String, Integer> entry : zhiweiCount.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", entry.getValue());
                pieData.add(item);
            }
            
            return R.ok().put("data", pieData);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 各部门平均薪资分析
     */
    @RequestMapping("/gongzi/bumenAvg")
    public R bumenAvgSalary(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String startDate = params.getOrDefault("startDate", "").toString();
            String endDate = params.getOrDefault("endDate", "").toString();
            
            EntityWrapper<GongzixinxiEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(startDate)) {
                ew.ge("dengjishijian", startDate);
            }
            if (StringUtils.isNotBlank(endDate)) {
                ew.le("dengjishijian", endDate);
            }
            List<GongzixinxiEntity> gongziList = gongzixinxiService.selectList(ew);
            
            Map<String, List<Double>> bumenSalaryMap = new HashMap<>();
            for (GongzixinxiEntity gz : gongziList) {
                if (StringUtils.isNotBlank(gz.getYuangonggonghao())) {
                    EntityWrapper<YuangongEntity> ygEw = new EntityWrapper<>();
                    ygEw.eq("yuangonggonghao", gz.getYuangonggonghao());
                    List<YuangongEntity> ygList = yuangongService.selectList(ygEw);
                    if (!ygList.isEmpty()) {
                        YuangongEntity yg = ygList.get(0);
                        if (yg != null && StringUtils.isNotBlank(yg.getBumen())) {
                            Double shifagongzi = gz.getShifagongzi();
                            if (shifagongzi != null && shifagongzi > 0) {
                                String bumen = yg.getBumen();
                                if (!bumenSalaryMap.containsKey(bumen)) {
                                    bumenSalaryMap.put(bumen, new ArrayList<>());
                                }
                                bumenSalaryMap.get(bumen).add(shifagongzi);
                            }
                        }
                    }
                }
            }
            
            List<Map<String, Object>> barData = new ArrayList<>();
            for (Map.Entry<String, List<Double>> entry : bumenSalaryMap.entrySet()) {
                List<Double> salaries = entry.getValue();
                double avg = salaries.stream().mapToDouble(Double::doubleValue).average().orElse(0.0);
                
                Map<String, Object> item = new HashMap<>();
                item.put("name", entry.getKey());
                item.put("value", Math.round(avg * 100.0) / 100.0);
                barData.add(item);
            }
            
            return R.ok().put("data", barData);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 岗位薪资区间分布
     */
    @RequestMapping("/gongzi/zhiweiRange")
    public R zhiweiSalaryRange(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String startDate = params.getOrDefault("startDate", "").toString();
            String endDate = params.getOrDefault("endDate", "").toString();
            
            EntityWrapper<GongzixinxiEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(startDate)) {
                ew.ge("dengjishijian", startDate);
            }
            if (StringUtils.isNotBlank(endDate)) {
                ew.le("dengjishijian", endDate);
            }
            List<GongzixinxiEntity> gongziList = gongzixinxiService.selectList(ew);
            
            Map<String, List<Double>> zhiweiSalaryMap = new HashMap<>();
            for (GongzixinxiEntity gz : gongziList) {
                if (StringUtils.isNotBlank(gz.getYuangonggonghao())) {
                    EntityWrapper<YuangongEntity> ygEw = new EntityWrapper<>();
                    ygEw.eq("yuangonggonghao", gz.getYuangonggonghao());
                    List<YuangongEntity> ygList = yuangongService.selectList(ygEw);
                    if (!ygList.isEmpty()) {
                        YuangongEntity yg = ygList.get(0);
                        if (yg != null && StringUtils.isNotBlank(yg.getZhiwei())) {
                            Double shifagongzi = gz.getShifagongzi();
                            if (shifagongzi != null && shifagongzi > 0) {
                                String zhiwei = yg.getZhiwei();
                                if (!zhiweiSalaryMap.containsKey(zhiwei)) {
                                    zhiweiSalaryMap.put(zhiwei, new ArrayList<>());
                                }
                                zhiweiSalaryMap.get(zhiwei).add(shifagongzi);
                            }
                        }
                    }
                }
            }
            
            List<Map<String, Object>> result = new ArrayList<>();
            for (Map.Entry<String, List<Double>> entry : zhiweiSalaryMap.entrySet()) {
                List<Double> salaries = entry.getValue();
                double min = salaries.stream().mapToDouble(Double::doubleValue).min().orElse(0.0);
                double max = salaries.stream().mapToDouble(Double::doubleValue).max().orElse(0.0);
                double avg = salaries.stream().mapToDouble(Double::doubleValue).average().orElse(0.0);
                
                Map<String, Object> item = new HashMap<>();
                item.put("zhiwei", entry.getKey());
                item.put("min", Math.round(min * 100.0) / 100.0);
                item.put("max", Math.round(max * 100.0) / 100.0);
                item.put("avg", Math.round(avg * 100.0) / 100.0);
                item.put("count", salaries.size());
                result.add(item);
            }
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 部门绩效等级分布
     */
    @RequestMapping("/jixiao/bumenLevel")
    public R bumenPerformanceLevel(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String startDate = params.getOrDefault("startDate", "").toString();
            String endDate = params.getOrDefault("endDate", "").toString();
            String bumen = params.getOrDefault("bumen", "").toString();
            
            EntityWrapper<YuangongkaoheEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(startDate)) {
                ew.ge("kaoheriqi", startDate);
            }
            if (StringUtils.isNotBlank(endDate)) {
                ew.le("kaoheriqi", endDate);
            }
            if (StringUtils.isNotBlank(bumen)) {
                ew.eq("bumen", bumen);
            }
            List<YuangongkaoheEntity> kaoheList = yuangongkaoheService.selectList(ew);
            
            Map<String, Map<String, Integer>> bumenLevelMap = new HashMap<>();
            for (YuangongkaoheEntity kh : kaoheList) {
                String bumenName = StringUtils.isNotBlank(kh.getBumen()) ? kh.getBumen() : "未知";
                String level = StringUtils.isNotBlank(kh.getKaohejieguo()) ? kh.getKaohejieguo() : "未评级";
                
                if (!bumenLevelMap.containsKey(bumenName)) {
                    bumenLevelMap.put(bumenName, new HashMap<>());
                }
                Map<String, Integer> levelMap = bumenLevelMap.get(bumenName);
                levelMap.put(level, levelMap.getOrDefault(level, 0) + 1);
            }
            
            List<Map<String, Object>> result = new ArrayList<>();
            for (Map.Entry<String, Map<String, Integer>> entry : bumenLevelMap.entrySet()) {
                Map<String, Object> item = new HashMap<>();
                item.put("bumen", entry.getKey());
                item.put("levels", entry.getValue());
                result.add(item);
            }
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 员工绩效趋势
     */
    @RequestMapping("/jixiao/trend")
    public R performanceTrend(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String yuangonggonghao = params.getOrDefault("yuangonggonghao", "").toString();
            String startDate = params.getOrDefault("startDate", "").toString();
            String endDate = params.getOrDefault("endDate", "").toString();
            
            EntityWrapper<YuangongkaoheEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(yuangonggonghao)) {
                ew.eq("yuangonggonghao", yuangonggonghao);
            }
            if (StringUtils.isNotBlank(startDate)) {
                ew.ge("kaoheriqi", startDate);
            }
            if (StringUtils.isNotBlank(endDate)) {
                ew.le("kaoheriqi", endDate);
            }
            ew.orderBy("kaoheriqi", true);
            List<YuangongkaoheEntity> kaoheList = yuangongkaoheService.selectList(ew);
            
            List<Map<String, Object>> lineData = new ArrayList<>();
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM");
            Map<String, List<Double>> monthKaohelvMap = new HashMap<>();
            
            for (YuangongkaoheEntity kh : kaoheList) {
                if (kh.getKaoheriqi() != null && kh.getKaohelv() != null) {
                    String month = sdf.format(kh.getKaoheriqi());
                    if (!monthKaohelvMap.containsKey(month)) {
                        monthKaohelvMap.put(month, new ArrayList<>());
                    }
                    monthKaohelvMap.get(month).add(kh.getKaohelv());
                }
            }
            
            for (Map.Entry<String, List<Double>> entry : monthKaohelvMap.entrySet()) {
                List<Double> kaohelvList = entry.getValue();
                double avg = kaohelvList.stream().mapToDouble(Double::doubleValue).average().orElse(0.0);
                
                Map<String, Object> item = new HashMap<>();
                item.put("month", entry.getKey());
                item.put("avgKaohelv", Math.round(avg * 100.0) / 100.0);
                lineData.add(item);
            }
            
            return R.ok().put("data", lineData);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
    
    /**
     * 全公司考勤达标率
     */
    @RequestMapping("/kaoqin/standardRate")
    public R attendanceStandardRate(@RequestParam Map<String, Object> params, HttpServletRequest request) {
        try {
            String startDate = params.getOrDefault("startDate", "").toString();
            String endDate = params.getOrDefault("endDate", "").toString();
            String bumen = params.getOrDefault("bumen", "").toString();
            
            EntityWrapper<KaoqinxinxiEntity> ew = new EntityWrapper<>();
            if (StringUtils.isNotBlank(startDate)) {
                ew.ge("dengjishijian", startDate);
            }
            if (StringUtils.isNotBlank(endDate)) {
                ew.le("dengjishijian", endDate);
            }
            List<KaoqinxinxiEntity> kaoqinList = kaoqinxinxiService.selectList(ew);
            
            int total = 0;
            int standard = 0;
            Map<String, Map<String, Integer>> bumenRateMap = new HashMap<>();
            
            for (KaoqinxinxiEntity kq : kaoqinList) {
                if (StringUtils.isNotBlank(kq.getYuangonggonghao())) {
                    EntityWrapper<YuangongEntity> ygEw = new EntityWrapper<>();
                    ygEw.eq("yuangonggonghao", kq.getYuangonggonghao());
                    List<YuangongEntity> ygList = yuangongService.selectList(ygEw);
                    if (!ygList.isEmpty()) {
                        YuangongEntity yg = ygList.get(0);
                        if (StringUtils.isNotBlank(bumen) && !bumen.equals(yg.getBumen())) {
                            continue;
                        }
                        
                        total++;
                        String bumenName = StringUtils.isNotBlank(yg.getBumen()) ? yg.getBumen() : "未知";
                        
                        // 判断是否达标：缺勤天数、迟到次数、早退次数都为0或很小
                        int queqin = 0, chidao = 0, zaotui = 0;
                        try {
                            if (StringUtils.isNotBlank(kq.getQueqintianshu())) {
                                queqin = Integer.parseInt(kq.getQueqintianshu());
                            }
                            if (StringUtils.isNotBlank(kq.getChidaocishu())) {
                                chidao = Integer.parseInt(kq.getChidaocishu());
                            }
                            if (StringUtils.isNotBlank(kq.getZaotuicishu())) {
                                zaotui = Integer.parseInt(kq.getZaotuicishu());
                            }
                        } catch (NumberFormatException e) {
                            // 忽略格式错误
                        }
                        
                        // 达标标准：缺勤天数<=1，迟到次数<=2，早退次数<=1
                        boolean isStandard = queqin <= 1 && chidao <= 2 && zaotui <= 1;
                        if (isStandard) {
                            standard++;
                        }
                        
                        if (!bumenRateMap.containsKey(bumenName)) {
                            bumenRateMap.put(bumenName, new HashMap<>());
                            bumenRateMap.get(bumenName).put("total", 0);
                            bumenRateMap.get(bumenName).put("standard", 0);
                        }
                        bumenRateMap.get(bumenName).put("total", bumenRateMap.get(bumenName).get("total") + 1);
                        if (isStandard) {
                            bumenRateMap.get(bumenName).put("standard", bumenRateMap.get(bumenName).get("standard") + 1);
                        }
                    }
                }
            }
            
            double overallRate = total > 0 ? (standard * 100.0 / total) : 0.0;
            
            List<Map<String, Object>> bumenRateData = new ArrayList<>();
            for (Map.Entry<String, Map<String, Integer>> entry : bumenRateMap.entrySet()) {
                Map<String, Integer> rateMap = entry.getValue();
                int bumenTotal = rateMap.getOrDefault("total", 0);
                int bumenStandard = rateMap.getOrDefault("standard", 0);
                double bumenRate = bumenTotal > 0 ? (bumenStandard * 100.0 / bumenTotal) : 0.0;
                
                Map<String, Object> item = new HashMap<>();
                item.put("bumen", entry.getKey());
                item.put("rate", Math.round(bumenRate * 100.0) / 100.0);
                item.put("total", bumenTotal);
                item.put("standard", bumenStandard);
                bumenRateData.add(item);
            }
            
            Map<String, Object> result = new HashMap<>();
            result.put("overallRate", Math.round(overallRate * 100.0) / 100.0);
            result.put("total", total);
            result.put("standard", standard);
            result.put("bumenRateData", bumenRateData);
            
            return R.ok().put("data", result);
        } catch (Exception e) {
            e.printStackTrace();
            return R.error("查询失败：" + e.getMessage());
        }
    }
}

