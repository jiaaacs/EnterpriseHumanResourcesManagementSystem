package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.PuguanEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.PuguanVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.PuguanView;


/**
 * 普管
 *
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface PuguanService extends IService<PuguanEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<PuguanVO> selectListVO(Wrapper<PuguanEntity> wrapper);
   	
   	PuguanVO selectVO(@Param("ew") Wrapper<PuguanEntity> wrapper);
   	
   	List<PuguanView> selectListView(Wrapper<PuguanEntity> wrapper);
   	
   	PuguanView selectView(@Param("ew") Wrapper<PuguanEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<PuguanEntity> wrapper);

   	

}

