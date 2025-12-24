package com.dao;

import com.entity.LaodonghetongBiangengEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 劳动合同变更
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
public interface LaodonghetongBiangengDao extends BaseMapper<LaodonghetongBiangengEntity> {
	
	List<LaodonghetongBiangengEntity> selectList(@Param("ew") Wrapper<LaodonghetongBiangengEntity> wrapper);
	
	List<LaodonghetongBiangengEntity> selectListView(Pagination page,@Param("ew") Wrapper<LaodonghetongBiangengEntity> wrapper);
	
}


