package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;

import com.entity.WenjianxinxiEntity;
import com.entity.view.WenjianxinxiView;

import com.service.WenjianxinxiService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 文件信息
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/wenjianxinxi")
public class WenjianxinxiController {
    @Autowired
    private WenjianxinxiService wenjianxinxiService;




    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WenjianxinxiEntity wenjianxinxi,
		HttpServletRequest request){
        EntityWrapper<WenjianxinxiEntity> ew = new EntityWrapper<WenjianxinxiEntity>();

		PageUtils page = wenjianxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wenjianxinxi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,WenjianxinxiEntity wenjianxinxi, 
		HttpServletRequest request){
        EntityWrapper<WenjianxinxiEntity> ew = new EntityWrapper<WenjianxinxiEntity>();

		PageUtils page = wenjianxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wenjianxinxi), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WenjianxinxiEntity wenjianxinxi){
       	EntityWrapper<WenjianxinxiEntity> ew = new EntityWrapper<WenjianxinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( wenjianxinxi, "wenjianxinxi")); 
        return R.ok().put("data", wenjianxinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WenjianxinxiEntity wenjianxinxi){
        EntityWrapper< WenjianxinxiEntity> ew = new EntityWrapper< WenjianxinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( wenjianxinxi, "wenjianxinxi")); 
		WenjianxinxiView wenjianxinxiView =  wenjianxinxiService.selectView(ew);
		return R.ok("查询文件信息成功").put("data", wenjianxinxiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WenjianxinxiEntity wenjianxinxi = wenjianxinxiService.selectById(id);
        return R.ok().put("data", wenjianxinxi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WenjianxinxiEntity wenjianxinxi = wenjianxinxiService.selectById(id);
        return R.ok().put("data", wenjianxinxi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody WenjianxinxiEntity wenjianxinxi, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(wenjianxinxi);
        wenjianxinxiService.insert(wenjianxinxi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody WenjianxinxiEntity wenjianxinxi, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(wenjianxinxi);
        wenjianxinxiService.insert(wenjianxinxi);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody WenjianxinxiEntity wenjianxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(wenjianxinxi);
        wenjianxinxiService.updateById(wenjianxinxi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        wenjianxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
