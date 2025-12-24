package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LizhiJiaojieEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 离职工作交接
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiJiaojieService extends IService<LizhiJiaojieEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LizhiJiaojieEntity> selectList(Wrapper<LizhiJiaojieEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LizhiJiaojieEntity> wrapper);

}

