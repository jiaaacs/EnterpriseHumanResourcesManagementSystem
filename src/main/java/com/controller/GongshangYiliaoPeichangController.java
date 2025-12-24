package com.controller;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.entity.GongshangYiliaoPeichangEntity;
import com.entity.GongshangxinxiEntity;
import com.entity.view.GongshangYiliaoPeichangView;
import com.service.GongshangYiliaoPeichangService;
import com.service.GongshangxinxiService;
import com.utils.MPUtil;
import com.utils.PageUtils;
import com.utils.R;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpServletRequest;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 工伤医疗与赔偿
 * 后端接口
 */
@RestController
@RequestMapping("/gongshang_yiliao_peichang")
public class GongshangYiliaoPeichangController {

    @Autowired
    private GongshangYiliaoPeichangService gongshangYiliaoPeichangService;

    @Autowired
    private GongshangxinxiService gongshangxinxiService;

    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, GongshangYiliaoPeichangEntity entity, HttpServletRequest request) {
        String tableName = request.getSession().getAttribute("tableName").toString();
        EntityWrapper<GongshangYiliaoPeichangEntity> ew = new EntityWrapper<>();

        // 普管按部门限定赔偿记录
        if ("puguan".equals(tableName)) {
            String bumen = (String) request.getSession().getAttribute("bumen");
            if (StringUtils.isNotBlank(bumen)) {
                // 查询本部门的所有工伤信息ID
                List<GongshangxinxiEntity> gongshangList = gongshangxinxiService.selectList(
                        new EntityWrapper<GongshangxinxiEntity>().eq("bumen", bumen)
                );
                if (gongshangList == null || gongshangList.isEmpty()) {
                    // 如果本部门没有工伤信息，返回空页
                    Page<GongshangYiliaoPeichangEntity> emptyPage = new Page<>(1, params.get("limit") == null ? 10 : Integer.parseInt(params.get("limit").toString()));
                    emptyPage.setRecords(java.util.Collections.emptyList());
                    emptyPage.setTotal(0);
                    return R.ok().put("data", new PageUtils(emptyPage));
                }
                List<Long> ids = gongshangList.stream()
                        .map(GongshangxinxiEntity::getId)
                        .filter(id -> id != null)
                        .collect(Collectors.toList());
                if (ids.isEmpty()) {
                    Page<GongshangYiliaoPeichangEntity> emptyPage = new Page<>(1, params.get("limit") == null ? 10 : Integer.parseInt(params.get("limit").toString()));
                    emptyPage.setRecords(java.util.Collections.emptyList());
                    emptyPage.setTotal(0);
                    return R.ok().put("data", new PageUtils(emptyPage));
                }
                // 使用数据库字段名（下划线格式）
                ew.in("gongshang_id", ids);
            }
        }

        PageUtils page = gongshangYiliaoPeichangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, entity), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 前端列表
     */
    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, GongshangYiliaoPeichangEntity entity, HttpServletRequest request) {
        EntityWrapper<GongshangYiliaoPeichangEntity> ew = new EntityWrapper<>();
        PageUtils page = gongshangYiliaoPeichangService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, entity), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(GongshangYiliaoPeichangEntity entity) {
        EntityWrapper<GongshangYiliaoPeichangEntity> ew = new EntityWrapper<>();
        ew.allEq(MPUtil.allEQMapPre(entity, "gongshang_yiliao_peichang"));
        return R.ok().put("data", gongshangYiliaoPeichangService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(GongshangYiliaoPeichangEntity entity) {
        EntityWrapper<GongshangYiliaoPeichangEntity> ew = new EntityWrapper<>();
        ew.allEq(MPUtil.allEQMapPre(entity, "gongshang_yiliao_peichang"));
        GongshangYiliaoPeichangView view = gongshangYiliaoPeichangService.selectView(ew);
        return R.ok("查询工伤医疗与赔偿成功").put("data", view);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        GongshangYiliaoPeichangEntity entity = gongshangYiliaoPeichangService.selectById(id);
        return R.ok().put("data", entity);
    }

    /**
     * 前端详情
     */
    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id) {
        GongshangYiliaoPeichangEntity entity = gongshangYiliaoPeichangService.selectById(id);
        return R.ok().put("data", entity);
    }

    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody GongshangYiliaoPeichangEntity entity, HttpServletRequest request) {
        if (StringUtils.isBlank(entity.getPeichangZhuangtai())) {
            entity.setPeichangZhuangtai("待处理");
        }
        gongshangYiliaoPeichangService.insert(entity);
        return R.ok();
    }

    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody GongshangYiliaoPeichangEntity entity, HttpServletRequest request) {
        if (StringUtils.isBlank(entity.getPeichangZhuangtai())) {
            entity.setPeichangZhuangtai("待处理");
        }
        gongshangYiliaoPeichangService.insert(entity);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody GongshangYiliaoPeichangEntity entity, HttpServletRequest request) {
        gongshangYiliaoPeichangService.updateById(entity);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        gongshangYiliaoPeichangService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
}

