package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.TuixiuxinxiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.TuixiuxinxiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.TuixiuxinxiView;


/**
 * 退休信息
 *
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuxinxiService extends IService<TuixiuxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TuixiuxinxiVO> selectListVO(Wrapper<TuixiuxinxiEntity> wrapper);
   	
   	TuixiuxinxiVO selectVO(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);
   	
   	List<TuixiuxinxiView> selectListView(Wrapper<TuixiuxinxiEntity> wrapper);
   	
   	TuixiuxinxiView selectView(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TuixiuxinxiEntity> wrapper);

   	

}


