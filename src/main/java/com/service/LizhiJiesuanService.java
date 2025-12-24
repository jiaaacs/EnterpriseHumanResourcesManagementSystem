package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LizhiJiesuanEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 离职薪资与社保结算
 *
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiJiesuanService extends IService<LizhiJiesuanEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LizhiJiesuanEntity> selectList(Wrapper<LizhiJiesuanEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LizhiJiesuanEntity> wrapper);

}

