package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.TuixiuShenpiEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 退休审批记录
 *
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuShenpiService extends IService<TuixiuShenpiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TuixiuShenpiEntity> selectList(Wrapper<TuixiuShenpiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TuixiuShenpiEntity> wrapper);

}


