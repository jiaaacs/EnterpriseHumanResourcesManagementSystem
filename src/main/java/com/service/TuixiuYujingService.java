package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.TuixiuYujingEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 退休预警
 *
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuYujingService extends IService<TuixiuYujingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TuixiuYujingEntity> selectList(Wrapper<TuixiuYujingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TuixiuYujingEntity> wrapper);

}


