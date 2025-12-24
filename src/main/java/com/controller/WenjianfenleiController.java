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

import com.entity.WenjianfenleiEntity;
import com.entity.view.WenjianfenleiView;

import com.service.WenjianfenleiService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 文件分类
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/wenjianfenlei")
public class WenjianfenleiController {
    @Autowired
    private WenjianfenleiService wenjianfenleiService;




    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,WenjianfenleiEntity wenjianfenlei,
		HttpServletRequest request){
        EntityWrapper<WenjianfenleiEntity> ew = new EntityWrapper<WenjianfenleiEntity>();

		PageUtils page = wenjianfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wenjianfenlei), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,WenjianfenleiEntity wenjianfenlei, 
		HttpServletRequest request){
        EntityWrapper<WenjianfenleiEntity> ew = new EntityWrapper<WenjianfenleiEntity>();

		PageUtils page = wenjianfenleiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, wenjianfenlei), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( WenjianfenleiEntity wenjianfenlei){
       	EntityWrapper<WenjianfenleiEntity> ew = new EntityWrapper<WenjianfenleiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( wenjianfenlei, "wenjianfenlei")); 
        return R.ok().put("data", wenjianfenleiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(WenjianfenleiEntity wenjianfenlei){
        EntityWrapper< WenjianfenleiEntity> ew = new EntityWrapper< WenjianfenleiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( wenjianfenlei, "wenjianfenlei")); 
		WenjianfenleiView wenjianfenleiView =  wenjianfenleiService.selectView(ew);
		return R.ok("查询文件分类成功").put("data", wenjianfenleiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        WenjianfenleiEntity wenjianfenlei = wenjianfenleiService.selectById(id);
        return R.ok().put("data", wenjianfenlei);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        WenjianfenleiEntity wenjianfenlei = wenjianfenleiService.selectById(id);
        return R.ok().put("data", wenjianfenlei);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody WenjianfenleiEntity wenjianfenlei, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(wenjianfenlei);
        wenjianfenleiService.insert(wenjianfenlei);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody WenjianfenleiEntity wenjianfenlei, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(wenjianfenlei);
        wenjianfenleiService.insert(wenjianfenlei);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody WenjianfenleiEntity wenjianfenlei, HttpServletRequest request){
        //ValidatorUtils.validateEntity(wenjianfenlei);
        wenjianfenleiService.updateById(wenjianfenlei);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        wenjianfenleiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
