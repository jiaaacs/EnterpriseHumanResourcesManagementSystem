package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.YuangongkaoheEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.YuangongkaoheVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.YuangongkaoheView;


/**
 * 员工考核
 *
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface YuangongkaoheService extends IService<YuangongkaoheEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<YuangongkaoheVO> selectListVO(Wrapper<YuangongkaoheEntity> wrapper);
   	
   	YuangongkaoheVO selectVO(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);
   	
   	List<YuangongkaoheView> selectListView(Wrapper<YuangongkaoheEntity> wrapper);
   	
   	YuangongkaoheView selectView(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<YuangongkaoheEntity> wrapper);

   	

}

