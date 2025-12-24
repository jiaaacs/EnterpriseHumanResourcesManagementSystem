package com.controller;

import java.util.Arrays;
import java.util.Map;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.entity.GanyufanganEntity;
import com.entity.LizhifengxianEntity;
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

/**
 * 干预方案管理
 * 后端接口
 * @author 
 * @email 
 * @date 2024-12-19
 */
@RestController
@RequestMapping("/ganyufangan")
public class GanyufanganController {
    @Autowired
    private GanyufanganService ganyufanganService;

    @Autowired
    private LizhifengxianService lizhifengxianService;

    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, GanyufanganEntity ganyufangan,
                  HttpServletRequest request){
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        EntityWrapper<GanyufanganEntity> ew = new EntityWrapper<GanyufanganEntity>();

        // 权限控制：员工无权查看干预方案
        if ("yuangong".equals(tableName)) {
            return R.error("员工无权查看干预方案");
        }

        // 普通管理员只能查看本部门的干预方案
        if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            ew.eq("bumen", bumen);
        }
        // 管理员可以查看全部，不需要额外过滤

        PageUtils page = ganyufanganService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, ganyufangan), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(GanyufanganEntity ganyufangan){
        EntityWrapper<GanyufanganEntity> ew = new EntityWrapper<GanyufanganEntity>();
        ew.allEq(MPUtil.allEQMapPre(ganyufangan, "ganyufangan"));
        return R.ok().put("data", ganyufanganService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(GanyufanganEntity ganyufangan){
        EntityWrapper<GanyufanganEntity> ew = new EntityWrapper<GanyufanganEntity>();
        ew.allEq(MPUtil.allEQMapPre(ganyufangan, "ganyufangan"));
        GanyufanganEntity ganyufanganView = ganyufanganService.selectOne(ew);
        return R.ok("查询干预方案成功").put("data", ganyufanganView);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id, HttpServletRequest request){
        GanyufanganEntity ganyufangan = ganyufanganService.selectById(id);
        if (ganyufangan == null) {
            return R.error("干预方案不存在");
        }

        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权查看干预方案");
        }

        if ("普管".equals(role)) {
            if (StringUtils.isBlank(bumen)) {
                return R.error("无法获取部门信息，无权查看干预方案");
            }
            if (StringUtils.isBlank(ganyufangan.getBumen())) {
                return R.error("干预方案缺少部门信息");
            }
            String userBumen = bumen.trim();
            String recordBumen = ganyufangan.getBumen().trim();
            if (!userBumen.equals(recordBumen)) {
                return R.error("无权查看其他部门的干预方案");
            }
        }

        return R.ok().put("data", ganyufangan);
    }

    /**
     * 前端详情
     */
    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        GanyufanganEntity ganyufangan = ganyufanganService.selectById(id);
        return R.ok().put("data", ganyufangan);
    }

    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody GanyufanganEntity ganyufangan, HttpServletRequest request){
        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权新增干预方案");
        }

        // 验证风险记录是否存在
        if (ganyufangan.getFengxianId() != null) {
            LizhifengxianEntity risk = lizhifengxianService.selectById(ganyufangan.getFengxianId());
            if (risk == null) {
                return R.error("关联的风险记录不存在");
            }

            // 普通管理员只能为本部门员工创建干预方案
            if ("普管".equals(role) && StringUtils.isNotBlank(bumen) && !bumen.equals(risk.getBumen())) {
                return R.error("无权为其他部门员工创建干预方案");
            }

            // 自动填充员工信息
            if (ganyufangan.getYuangongId() == null) {
                ganyufangan.setYuangongId(risk.getYuangongId());
            }
            if (StringUtils.isBlank(ganyufangan.getXingming())) {
                ganyufangan.setXingming(risk.getXingming());
            }
            if (StringUtils.isBlank(ganyufangan.getBumen())) {
                ganyufangan.setBumen(risk.getBumen());
            }
            if (StringUtils.isBlank(ganyufangan.getFengxianDengji())) {
                ganyufangan.setFengxianDengji(risk.getFengxianDengji());
            }
        }

        if (StringUtils.isBlank(ganyufangan.getZhixingStatus())) {
            ganyufangan.setZhixingStatus("待执行");
        }
        if (ganyufangan.getChuangjianShijian() == null) {
            ganyufangan.setChuangjianShijian(new Date());
        }
        if (StringUtils.isBlank(ganyufangan.getFuzeren())) {
            ganyufangan.setFuzeren((String) request.getSession().getAttribute("username"));
        }

        ganyufanganService.insert(ganyufangan);

        // 更新风险记录的预警状态
        if (ganyufangan.getFengxianId() != null) {
            LizhifengxianEntity risk = lizhifengxianService.selectById(ganyufangan.getFengxianId());
            if (risk != null && "未干预".equals(risk.getYujingStatus())) {
                risk.setYujingStatus("干预中");
                lizhifengxianService.updateById(risk);
            }
        }

        return R.ok();
    }

    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody GanyufanganEntity ganyufangan, HttpServletRequest request){
        return save(ganyufangan, request);
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody GanyufanganEntity ganyufangan, HttpServletRequest request){
        // 权限检查
        String role = (String) request.getSession().getAttribute("role");
        String bumen = (String) request.getSession().getAttribute("bumen");
        String tableName = (String) request.getSession().getAttribute("tableName");

        if ("yuangong".equals(tableName)) {
            return R.error("员工无权修改干预方案");
        }

        if ("普管".equals(role)) {
            GanyufanganEntity oldPlan = ganyufanganService.selectById(ganyufangan.getId());
            if (oldPlan != null && StringUtils.isNotBlank(bumen) && !bumen.equals(oldPlan.getBumen())) {
                return R.error("无权修改其他部门的干预方案");
            }
        }

        ganyufanganService.updateById(ganyufangan);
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
            return R.error("员工无权删除干预方案");
        }

        if ("普管".equals(role) && StringUtils.isNotBlank(bumen)) {
            List<GanyufanganEntity> plans = ganyufanganService.selectBatchIds(Arrays.asList(ids));
            for (GanyufanganEntity plan : plans) {
                if (!bumen.equals(plan.getBumen())) {
                    return R.error("无权删除其他部门的干预方案");
                }
            }
        }

        ganyufanganService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}

