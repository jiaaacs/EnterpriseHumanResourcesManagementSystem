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
import cn.hutool.core.util.StrUtil;
import com.entity.BumenEntity;
import com.entity.YuangongEntity;
import com.entity.YuangongdanganEntity;
import com.service.*;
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

import com.entity.RenshidiaodongEntity;
import com.entity.view.RenshidiaodongView;

import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 人事调动
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/renshidiaodong")
public class RenshidiaodongController {
    @Autowired
    private RenshidiaodongService renshidiaodongService;

    @Autowired
    private YuangongService yuangongService;

    @Autowired
    private BumenService bumenService;

    @Autowired
    private YuangongdanganService yuangongdanganService;
    



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,RenshidiaodongEntity renshidiaodong,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yuangong")) {
			renshidiaodong.setYuangonggonghao((String)request.getSession().getAttribute("username"));
		}else if (tableName.equals("puguan")) {
            String bumen = (String) request.getSession().getAttribute("bumen");
            if (StringUtils.isNotBlank(bumen)) {
                renshidiaodong.setBumen(bumen);
            }
        }
        EntityWrapper<RenshidiaodongEntity> ew = new EntityWrapper<RenshidiaodongEntity>();

		PageUtils page = renshidiaodongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, renshidiaodong), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,RenshidiaodongEntity renshidiaodong, 
		HttpServletRequest request){
        EntityWrapper<RenshidiaodongEntity> ew = new EntityWrapper<RenshidiaodongEntity>();

		PageUtils page = renshidiaodongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, renshidiaodong), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( RenshidiaodongEntity renshidiaodong){
       	EntityWrapper<RenshidiaodongEntity> ew = new EntityWrapper<RenshidiaodongEntity>();
      	ew.allEq(MPUtil.allEQMapPre( renshidiaodong, "renshidiaodong")); 
        return R.ok().put("data", renshidiaodongService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(RenshidiaodongEntity renshidiaodong){
        EntityWrapper< RenshidiaodongEntity> ew = new EntityWrapper< RenshidiaodongEntity>();
 		ew.allEq(MPUtil.allEQMapPre( renshidiaodong, "renshidiaodong")); 
		RenshidiaodongView renshidiaodongView =  renshidiaodongService.selectView(ew);
		return R.ok("查询人事调动成功").put("data", renshidiaodongView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        RenshidiaodongEntity renshidiaodong = renshidiaodongService.selectById(id);
        return R.ok().put("data", renshidiaodong);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        RenshidiaodongEntity renshidiaodong = renshidiaodongService.selectById(id);
        return R.ok().put("data", renshidiaodong);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody RenshidiaodongEntity renshidiaodong, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(renshidiaodong);
        renshidiaodongService.insert(renshidiaodong);
        YuangongEntity yuangong= yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao",renshidiaodong.getYuangonggonghao()));
        if(ObjectUtil.isNotNull(yuangong)){
            yuangong.setZhiwei(renshidiaodong.getDiaodongzhiwei());
            yuangong.setBumen(renshidiaodong.getDiaodongbumen());
            yuangongService.updateById(yuangong);
        }
        YuangongdanganEntity yuangongdangan= yuangongdanganService.selectOne(new EntityWrapper<YuangongdanganEntity>().eq("yuangonggonghao",yuangong.getYuangonggonghao()));
        if(ObjectUtil.isNotNull(yuangongdangan)){
            yuangongdangan.setZhiwei(renshidiaodong.getDiaodongzhiwei());
            yuangongdangan.setBumen(renshidiaodong.getDiaodongbumen());
            yuangongdanganService.updateById(yuangongdangan);
        }
        if(!renshidiaodong.getBumen().equals(renshidiaodong.getDiaodongbumen())){
            BumenEntity bumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",renshidiaodong.getBumen()));
            int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", renshidiaodong.getBumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(bumen);
            BumenEntity oldBumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",renshidiaodong.getDiaodongbumen()));
            count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", renshidiaodong.getDiaodongbumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(oldBumen);
        }
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody RenshidiaodongEntity renshidiaodong, HttpServletRequest request){
    	//ValidatorUtils.validateEntity(renshidiaodong);
        renshidiaodongService.insert(renshidiaodong);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody RenshidiaodongEntity renshidiaodong, HttpServletRequest request){
        //ValidatorUtils.validateEntity(renshidiaodong);
        renshidiaodongService.updateById(renshidiaodong);//全部更新
        YuangongEntity yuangong= yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao",renshidiaodong.getYuangonggonghao()));
        if(ObjectUtil.isNotNull(yuangong)){
            yuangong.setZhiwei(renshidiaodong.getDiaodongzhiwei());
            yuangong.setBumen(renshidiaodong.getDiaodongbumen());
            yuangongService.updateById(yuangong);
        }
        YuangongdanganEntity yuangongdangan= yuangongdanganService.selectOne(new EntityWrapper<YuangongdanganEntity>().eq("yuangonggonghao",yuangong.getYuangonggonghao()));
        if(ObjectUtil.isNotNull(yuangongdangan)){
            yuangongdangan.setZhiwei(renshidiaodong.getDiaodongzhiwei());
            yuangongdangan.setBumen(renshidiaodong.getDiaodongbumen());
            yuangongdanganService.updateById(yuangongdangan);
        }
        if(!renshidiaodong.getBumen().equals(renshidiaodong.getDiaodongbumen())){
            BumenEntity bumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",renshidiaodong.getBumen()));
            int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", renshidiaodong.getBumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(bumen);
            BumenEntity oldBumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",renshidiaodong.getDiaodongbumen()));
            count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", renshidiaodong.getDiaodongbumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(oldBumen);
        }
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        renshidiaodongService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	










}
