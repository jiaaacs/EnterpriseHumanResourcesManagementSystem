package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LizhiShenqingEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 离职申请
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiShenqingService extends IService<LizhiShenqingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LizhiShenqingEntity> selectList(Wrapper<LizhiShenqingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LizhiShenqingEntity> wrapper);

}

