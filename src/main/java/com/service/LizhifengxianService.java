package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.LizhifengxianEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;


/**
 * 离职风险
 *
 * @author 
 * @email 
 * @date 2024-12-19
 */
public interface LizhifengxianService extends IService<LizhifengxianEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<LizhifengxianEntity> selectListView(Wrapper<LizhifengxianEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<LizhifengxianEntity> wrapper);
   	

}

