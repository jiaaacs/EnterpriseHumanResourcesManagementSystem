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
import com.entity.PuguanEntity;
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

import com.entity.YuangongEntity;
import com.entity.view.YuangongView;

import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;
import java.util.stream.Collectors;

/**
 * 员工
 * 后端接口
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@RestController
@RequestMapping("/yuangong")
public class YuangongController {
    @Autowired
    private YuangongService yuangongService;

    @Autowired
    private YuangongdanganService yuangongdanganService;

    @Autowired
    private PuguanService puguanService;
    
	@Autowired
	private TokenService tokenService;

    @Autowired
    private BumenService bumenService;
	/**
	 * 登录
	 */
	@IgnoreAuth
	@RequestMapping(value = "/login")
	public R login(String username, String password, String captcha, HttpServletRequest request) {
		YuangongEntity u = yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", username));
		if(u==null || !u.getMima().equals(password)) {
			return R.error("账号或密码不正确");
		}
		
		String token = tokenService.generateToken(u.getId(), username,"yuangong",  "员工" ,"");
		return R.ok().put("token", token);
	}


	
	/**
     * 注册
     */
	@IgnoreAuth
    @RequestMapping("/register")
    public R register(@RequestBody YuangongEntity yuangong){
    	//ValidatorUtils.validateEntity(yuangong);
    	YuangongEntity u = yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao()));
		if(u!=null) {
			return R.error("注册用户已存在");
		}
		Long uId = new Date().getTime();
		yuangong.setId(uId);
        yuangongService.insert(yuangong);
        if("主管".equals(yuangong.getZhiwei())){
            PuguanEntity puguan = new PuguanEntity();
            puguan.setAddtime(new Date());
            puguan.setXingming(yuangong.getYuangongxingming());
            puguan.setMima(yuangong.getMima());
            puguan.setTouxiang(yuangong.getTouxiang());
            puguan.setDianhua(yuangong.getLianxidianhua());
            puguan.setZhanghao(yuangong.getYuangonggonghao());
            puguan.setId(new Date().getTime());
            puguanService.insert(puguan);
        }
        if(StrUtil.isNotEmpty(yuangong.getBumen())){
            BumenEntity bumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",yuangong.getBumen()));
            int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", yuangong.getBumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(bumen);
        }
        return R.ok();
    }

	
	/**
	 * 退出
	 */
	@RequestMapping("/logout")
	public R logout(HttpServletRequest request) {
		request.getSession().invalidate();
		return R.ok("退出成功");
	}
	
	/**
     * 获取用户的session用户信息
     */
    @RequestMapping("/session")
    public R getCurrUser(HttpServletRequest request){
    	Long id = (Long)request.getSession().getAttribute("userId");
        YuangongEntity u = yuangongService.selectById(id);
        return R.ok().put("data", u);
    }
    
    /**
     * 密码重置
     */
    @IgnoreAuth
	@RequestMapping(value = "/resetPass")
    public R resetPass(String username, HttpServletRequest request){
    	YuangongEntity u = yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", username));
    	if(u==null) {
    		return R.error("账号不存在");
    	}
        u.setMima("123456");
        yuangongService.updateById(u);
        return R.ok("密码已重置为：123456");
    }



    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,YuangongEntity yuangong,
		HttpServletRequest request){
        EntityWrapper<YuangongEntity> ew = new EntityWrapper<YuangongEntity>();
        String bumen = (String)request.getSession().getAttribute("bumen");
        if(StringUtils.isNotBlank(bumen)){
            params.put("bumen",bumen);
            yuangong.setBumen(bumen);
        }
		PageUtils page = yuangongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yuangong), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,YuangongEntity yuangong, 
		HttpServletRequest request){
        EntityWrapper<YuangongEntity> ew = new EntityWrapper<YuangongEntity>();

		PageUtils page = yuangongService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, yuangong), params), params));
        return R.ok().put("data", page);
    }



	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( YuangongEntity yuangong){
       	EntityWrapper<YuangongEntity> ew = new EntityWrapper<YuangongEntity>();
      	ew.allEq(MPUtil.allEQMapPre( yuangong, "yuangong")); 
        return R.ok().put("data", yuangongService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(YuangongEntity yuangong){
        EntityWrapper< YuangongEntity> ew = new EntityWrapper< YuangongEntity>();
 		ew.allEq(MPUtil.allEQMapPre( yuangong, "yuangong")); 
		YuangongView yuangongView =  yuangongService.selectView(ew);
		return R.ok("查询员工成功").put("data", yuangongView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        YuangongEntity yuangong = yuangongService.selectById(id);
        return R.ok().put("data", yuangong);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        YuangongEntity yuangong = yuangongService.selectById(id);
        return R.ok().put("data", yuangong);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody YuangongEntity yuangong, HttpServletRequest request){
        if(yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao()))>0) {
            return R.error("员工工号已存在");
        }
    	yuangong.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yuangong);
    	YuangongEntity u = yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao()));
		if(u!=null) {
			return R.error("用户已存在");
		}
		yuangong.setId(new Date().getTime());
        yuangongService.insert(yuangong);
        if(StrUtil.isNotEmpty(yuangong.getBumen())){
            BumenEntity bumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",yuangong.getBumen()));
            int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", yuangong.getBumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(bumen);
        }
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody YuangongEntity yuangong, HttpServletRequest request){
        if(yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao()))>0) {
            return R.error("员工工号已存在");
        }
    	yuangong.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(yuangong);
    	YuangongEntity u = yuangongService.selectOne(new EntityWrapper<YuangongEntity>().eq("yuangonggonghao", yuangong.getYuangonggonghao()));
		if(u!=null) {
			return R.error("用户已存在");
		}
		yuangong.setId(new Date().getTime());
        yuangongService.insert(yuangong);
        return R.ok();
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody YuangongEntity yuangong, HttpServletRequest request){
        //ValidatorUtils.validateEntity(yuangong);
        if(yuangongService.selectCount(new EntityWrapper<YuangongEntity>().ne("id", yuangong.getId()).eq("yuangonggonghao", yuangong.getYuangonggonghao()))>0) {
            return R.error("员工工号已存在");
        }
        YuangongEntity oldYuangond= yuangongService.selectById(yuangong.getId());
        yuangongService.updateById(yuangong);//全部更新
        YuangongdanganEntity yuangongdangan= yuangongdanganService.selectOne(new EntityWrapper<YuangongdanganEntity>().eq("yuangonggonghao",yuangong.getYuangonggonghao()));
        if(ObjectUtil.isNotNull(yuangongdangan)){
            yuangongdangan.setYuangongxingming(yuangong.getYuangongxingming());
            yuangongdangan.setXingbie(yuangong.getXingbie());
            yuangongdangan.setLianxidianhua(yuangong.getLianxidianhua());
            yuangongdangan.setZhiwei(yuangong.getZhiwei());
            yuangongdangan.setBumen(yuangong.getBumen());
            yuangongdangan.setJibengongzi(yuangong.getJibengongzi());
            yuangongdangan.setTouxiang(yuangong.getTouxiang());
            yuangongdanganService.updateById(yuangongdangan);
        }
        if(StrUtil.isNotEmpty(yuangong.getBumen())&&!yuangong.getBumen().equals(oldYuangond.getBumen())){
            BumenEntity bumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",yuangong.getBumen()));
            int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", yuangong.getBumen()));
            bumen.setRenshu(count+"");
            bumenService.updateById(bumen);
            BumenEntity oldBumen= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",oldYuangond.getBumen()));
             count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", oldYuangond.getBumen()));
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
       List<String> bumens= yuangongService.selectBatchIds(Arrays.asList(ids)).stream().map(it->it.getBumen()).distinct().collect(Collectors.toList());
        yuangongService.deleteBatchIds(Arrays.asList(ids));
        for(String bumen:bumens){
            if(StrUtil.isNotEmpty(bumen)){
                BumenEntity bumenEntity= bumenService.selectOne(new EntityWrapper<BumenEntity>().eq("bumen",bumen));
                int count= yuangongService.selectCount(new EntityWrapper<YuangongEntity>().eq("bumen", bumen));
                bumenEntity.setRenshu(count+"");
                bumenService.updateById(bumenEntity);
            }
        }
        return R.ok();
    }
    
	










}
