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

import cn.hutool.core.util.ObjectUtil;
import com.entity.YuangongEntity;
import com.service.YuangongService;
import com.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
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

import com.entity.DakadengjiEntity;
import com.entity.view.DakadengjiView;

import com.service.DakadengjiService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 打卡登记
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/dakadengji")
public class DakadengjiController {
    @Autowired
    private DakadengjiService dakadengjiService;


    @Autowired
    private YuangongService yuangongService;

    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,DakadengjiEntity dakadengji,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yuangong")) {
			dakadengji.setYuangonggonghao((String)request.getSession().getAttribute("username"));
		}else if (tableName.equals("puguan")) {
            String bumen = (String) request.getSession().getAttribute("bumen");
            if (StringUtils.isNotBlank(bumen)) {
                dakadengji.setBumen(bumen);
            }
        }
        EntityWrapper<DakadengjiEntity> ew = new EntityWrapper<DakadengjiEntity>();

		PageUtils page = dakadengjiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dakadengji), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,DakadengjiEntity dakadengji, 
		HttpServletRequest request){
        EntityWrapper<DakadengjiEntity> ew = new EntityWrapper<DakadengjiEntity>();

		PageUtils page = dakadengjiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, dakadengji), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( DakadengjiEntity dakadengji){
       	EntityWrapper<DakadengjiEntity> ew = new EntityWrapper<DakadengjiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( dakadengji, "dakadengji")); 
        return R.ok().put("data", dakadengjiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(DakadengjiEntity dakadengji){
        EntityWrapper< DakadengjiEntity> ew = new EntityWrapper< DakadengjiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( dakadengji, "dakadengji")); 
		DakadengjiView dakadengjiView =  dakadengjiService.selectView(ew);
		return R.ok("查询打卡登记成功").put("data", dakadengjiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        DakadengjiEntity dakadengji = dakadengjiService.selectById(id);
        return R.ok().put("data", dakadengji);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        DakadengjiEntity dakadengji = dakadengjiService.selectById(id);
        return R.ok().put("data", dakadengji);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody DakadengjiEntity dakadengji, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(dakadengji);
        YuangongEntity yuangong=yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", dakadengji.getYuangonggonghao())) ;
        if(ObjectUtil.isNotNull(yuangong)){
            dakadengji.setBumen(yuangong.getBumen());
        }
        dakadengjiService.insert(dakadengji);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody DakadengjiEntity dakadengji, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(dakadengji);
        YuangongEntity yuangong=yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", dakadengji.getYuangonggonghao())) ;
        if(ObjectUtil.isNotNull(yuangong)){
            dakadengji.setBumen(yuangong.getBumen());
        }
        dakadengjiService.insert(dakadengji);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody DakadengjiEntity dakadengji, HttpServletRequest request){
        //ValidatorUtils.validateEntity(dakadengji);
        dakadengjiService.updateById(dakadengji);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        dakadengjiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
