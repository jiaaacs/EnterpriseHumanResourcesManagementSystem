package com.controller;

import com.annotation.IgnoreAuth;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.entity.GongshangxinxiEntity;
import com.entity.YuangongEntity;
import com.entity.view.GongshangxinxiView;
import com.service.GongshangxinxiService;
import com.service.YuangongService;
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
import java.util.Map;

/**
 * 工伤信息
 * 后端接口
 */
@RestController
@RequestMapping("/gongshangxinxi")
public class GongshangxinxiController {

    @Autowired
    private GongshangxinxiService gongshangxinxiService;

    @Autowired
    private YuangongService yuangongService;

    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params, GongshangxinxiEntity gongshangxinxi, HttpServletRequest request) {
        String tableName = request.getSession().getAttribute("tableName").toString();
        if ("yuangong".equals(tableName)) {
            // 员工只能查看自己的工伤记录
            Long userId = (Long) request.getSession().getAttribute("userId");
            if (userId != null) {
                gongshangxinxi.setYuangongId(userId);
            }
        } else if ("puguan".equals(tableName)) {
            // 普管只能看到本部门
            String bumen = (String) request.getSession().getAttribute("bumen");
            if (StringUtils.isNotBlank(bumen)) {
                gongshangxinxi.setBumen(bumen);
            }
        }
        EntityWrapper<GongshangxinxiEntity> ew = new EntityWrapper<>();
        PageUtils page = gongshangxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, gongshangxinxi), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 前端列表
     */
    @IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params, GongshangxinxiEntity gongshangxinxi, HttpServletRequest request) {
        EntityWrapper<GongshangxinxiEntity> ew = new EntityWrapper<>();
        PageUtils page = gongshangxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, gongshangxinxi), params), params));
        return R.ok().put("data", page);
    }

    /**
     * 列表
     */
    @RequestMapping("/lists")
    public R list(GongshangxinxiEntity gongshangxinxi) {
        EntityWrapper<GongshangxinxiEntity> ew = new EntityWrapper<>();
        ew.allEq(MPUtil.allEQMapPre(gongshangxinxi, "gongshangxinxi"));
        return R.ok().put("data", gongshangxinxiService.selectListView(ew));
    }

    /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(GongshangxinxiEntity gongshangxinxi) {
        EntityWrapper<GongshangxinxiEntity> ew = new EntityWrapper<>();
        ew.allEq(MPUtil.allEQMapPre(gongshangxinxi, "gongshangxinxi"));
        GongshangxinxiView view = gongshangxinxiService.selectView(ew);
        return R.ok("查询工伤信息成功").put("data", view);
    }

    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id) {
        GongshangxinxiEntity gongshangxinxi = gongshangxinxiService.selectById(id);
        return R.ok().put("data", gongshangxinxi);
    }

    /**
     * 前端详情
     */
    @IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id) {
        GongshangxinxiEntity gongshangxinxi = gongshangxinxiService.selectById(id);
        return R.ok().put("data", gongshangxinxi);
    }

    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody GongshangxinxiEntity gongshangxinxi, HttpServletRequest request) {
        if (gongshangxinxi.getYuangongId() == null) {
            gongshangxinxi.setYuangongId((Long) request.getSession().getAttribute("userId"));
        }
        fillEmployeeInfo(gongshangxinxi);
        if (StringUtils.isBlank(gongshangxinxi.getStatus())) {
            gongshangxinxi.setStatus("待审核");
        }
        gongshangxinxiService.insert(gongshangxinxi);
        return R.ok();
    }

    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody GongshangxinxiEntity gongshangxinxi, HttpServletRequest request) {
        if (gongshangxinxi.getYuangongId() == null) {
            gongshangxinxi.setYuangongId((Long) request.getSession().getAttribute("userId"));
        }
        fillEmployeeInfo(gongshangxinxi);
        if (StringUtils.isBlank(gongshangxinxi.getStatus())) {
            gongshangxinxi.setStatus("待审核");
        }
        gongshangxinxiService.insert(gongshangxinxi);
        return R.ok();
    }

    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody GongshangxinxiEntity gongshangxinxi, HttpServletRequest request) {
        gongshangxinxiService.updateById(gongshangxinxi);
        return R.ok();
    }

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids) {
        gongshangxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }

    private void fillEmployeeInfo(GongshangxinxiEntity entity) {
        if (entity.getYuangongId() != null) {
            YuangongEntity yg = yuangongService.selectById(entity.getYuangongId());
            if (yg != null) {
                entity.setXingming(yg.getYuangongxingming());
                entity.setBumen(yg.getBumen());
                entity.setShenbaoRen(yg.getYuangonggonghao());
            }
        }
    }
}

