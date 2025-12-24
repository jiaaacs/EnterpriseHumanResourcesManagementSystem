package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LaodonghetongEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 劳动合同
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
public interface LaodonghetongService extends IService<LaodonghetongEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LaodonghetongEntity> selectList(Wrapper<LaodonghetongEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LaodonghetongEntity> wrapper);

}


