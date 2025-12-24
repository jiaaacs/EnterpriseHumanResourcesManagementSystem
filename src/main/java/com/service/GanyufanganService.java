package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.GanyufanganEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;


/**
 * 干预方案
 *
 * @author 
 * @email 
 * @date 2024-12-19
 */
public interface GanyufanganService extends IService<GanyufanganEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<GanyufanganEntity> selectListView(Wrapper<GanyufanganEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<GanyufanganEntity> wrapper);
   	

}

