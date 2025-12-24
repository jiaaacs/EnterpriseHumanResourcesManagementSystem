package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LaodonghetongBiangengEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 劳动合同变更
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
public interface LaodonghetongBiangengService extends IService<LaodonghetongBiangengEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LaodonghetongBiangengEntity> selectList(Wrapper<LaodonghetongBiangengEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LaodonghetongBiangengEntity> wrapper);

}


