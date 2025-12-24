package com.dao;

import com.entity.LaodonghetongEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 劳动合同
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
public interface LaodonghetongDao extends BaseMapper<LaodonghetongEntity> {
	
	List<LaodonghetongEntity> selectList(@Param("ew") Wrapper<LaodonghetongEntity> wrapper);
	
	List<LaodonghetongEntity> selectListView(Pagination page,@Param("ew") Wrapper<LaodonghetongEntity> wrapper);
	
}


