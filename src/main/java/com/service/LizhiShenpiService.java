package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LizhiShenpiEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 离职审批记录
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiShenpiService extends IService<LizhiShenpiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LizhiShenpiEntity> selectList(Wrapper<LizhiShenpiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LizhiShenpiEntity> wrapper);

}

