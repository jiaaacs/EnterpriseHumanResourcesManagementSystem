package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.TuixiuDaiyuEntity;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;


/**
 * 退休待遇与清算
 *
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuDaiyuService extends IService<TuixiuDaiyuEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TuixiuDaiyuEntity> selectList(Wrapper<TuixiuDaiyuEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TuixiuDaiyuEntity> wrapper);

}


