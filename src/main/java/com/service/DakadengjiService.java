package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DakadengjiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DakadengjiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DakadengjiView;


/**
 * 打卡登记
 *
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface DakadengjiService extends IService<DakadengjiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DakadengjiVO> selectListVO(Wrapper<DakadengjiEntity> wrapper);
   	
   	DakadengjiVO selectVO(@Param("ew") Wrapper<DakadengjiEntity> wrapper);
   	
   	List<DakadengjiView> selectListView(Wrapper<DakadengjiEntity> wrapper);
   	
   	DakadengjiView selectView(@Param("ew") Wrapper<DakadengjiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DakadengjiEntity> wrapper);

   	

}

