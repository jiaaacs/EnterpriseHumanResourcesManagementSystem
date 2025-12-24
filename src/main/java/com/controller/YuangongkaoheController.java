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

import com.entity.YuangongkaoheEntity;
import com.entity.view.YuangongkaoheView;

import com.service.YuangongkaoheService;
import com.service.TokenService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 员工考核
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/yuangongkaohe")
public class YuangongkaoheController {
    @Autowired
    private YuangongkaoheService yuangongkaoheService;




    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YuangongkaoheEntity yuangongkaohe,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yuangong")) {
			yuangongkaohe.setYuangonggonghao((String)request.getSession().getAttribute("username"));
		}else {
            String bumen = (String) request.getSession().getAttribute("bumen");
            if (StringUtils.isNotBlank(bumen)) {
                yuangongkaohe.setBumen(bumen);
            }
        }
        EntityWrapper<YuangongkaoheEntity> ew = new EntityWrapper<YuangongkaoheEntity>();

		PageUtils page = yuangongkaoheService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yuangongkaohe), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YuangongkaoheEntity yuangongkaohe, 
		HttpServletRequest request){
        EntityWrapper<YuangongkaoheEntity> ew = new EntityWrapper<YuangongkaoheEntity>();

		PageUtils page = yuangongkaoheService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yuangongkaohe), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YuangongkaoheEntity yuangongkaohe){
       	EntityWrapper<YuangongkaoheEntity> ew = new EntityWrapper<YuangongkaoheEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yuangongkaohe, "yuangongkaohe")); 
        return R.ok().put("data", yuangongkaoheService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YuangongkaoheEntity yuangongkaohe){
        EntityWrapper< YuangongkaoheEntity> ew = new EntityWrapper< YuangongkaoheEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yuangongkaohe, "yuangongkaohe")); 
		YuangongkaoheView yuangongkaoheView =  yuangongkaoheService.selectView(ew);
		return R.ok("查询员工考核成功").put("data", yuangongkaoheView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YuangongkaoheEntity yuangongkaohe = yuangongkaoheService.selectById(id);
        return R.ok().put("data", yuangongkaohe);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YuangongkaoheEntity yuangongkaohe = yuangongkaoheService.selectById(id);
        return R.ok().put("data", yuangongkaohe);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YuangongkaoheEntity yuangongkaohe, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(yuangongkaohe);
        yuangongkaoheService.insert(yuangongkaohe);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @IgnoreAuth
    @RequestMapping("/add")
    public R add(@RequestBody YuangongkaoheEntity yuangongkaohe, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(yuangongkaohe);
        yuangongkaoheService.insert(yuangongkaohe);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YuangongkaoheEntity yuangongkaohe, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yuangongkaohe);
        yuangongkaoheService.updateById(yuangongkaohe);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        yuangongkaoheService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
