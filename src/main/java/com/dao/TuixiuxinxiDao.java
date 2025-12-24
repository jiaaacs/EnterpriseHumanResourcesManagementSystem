package com.dao;

import com.entity.TuixiuxinxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.TuixiuxinxiVO;
import com.entity.view.TuixiuxinxiView;


/**
 * 退休信息
 * 
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuxinxiDao extends BaseMapper<TuixiuxinxiEntity> {
	
	List<TuixiuxinxiVO> selectListVO(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);
	
	TuixiuxinxiVO selectVO(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);
	
	List<TuixiuxinxiView> selectListView(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);

	List<TuixiuxinxiView> selectListView(Pagination page,@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);

	
	TuixiuxinxiView selectView(@Param("ew") Wrapper<TuixiuxinxiEntity> wrapper);
	

}


