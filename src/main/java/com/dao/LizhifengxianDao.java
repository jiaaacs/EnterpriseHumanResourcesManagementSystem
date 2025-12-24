package com.dao;

import com.entity.LizhifengxianEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 离职风险
 * 
 * @author 
 * @email 
 * @date 2024-12-19
 */
public interface LizhifengxianDao extends BaseMapper<LizhifengxianEntity> {
	
	List<LizhifengxianEntity> selectListView(@Param("ew") Wrapper<LizhifengxianEntity> wrapper);

	List<LizhifengxianEntity> selectListView(Pagination page,@Param("ew") Wrapper<LizhifengxianEntity> wrapper);
	
}

