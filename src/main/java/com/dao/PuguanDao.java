package com.dao;

import com.entity.PuguanEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.PuguanVO;
import com.entity.view.PuguanView;


/**
 * 普管
 * 
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface PuguanDao extends BaseMapper<PuguanEntity> {
	
	List<PuguanVO> selectListVO(@Param("ew") Wrapper<PuguanEntity> wrapper);
	
	PuguanVO selectVO(@Param("ew") Wrapper<PuguanEntity> wrapper);
	
	List<PuguanView> selectListView(@Param("ew") Wrapper<PuguanEntity> wrapper);

	List<PuguanView> selectListView(Pagination page,@Param("ew") Wrapper<PuguanEntity> wrapper);

	
	PuguanView selectView(@Param("ew") Wrapper<PuguanEntity> wrapper);
	

}
