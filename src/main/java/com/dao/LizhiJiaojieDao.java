package com.dao;

import com.entity.LizhiJiaojieEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 离职工作交接
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiJiaojieDao extends BaseMapper<LizhiJiaojieEntity> {
	
	List<LizhiJiaojieEntity> selectList(@Param("ew") Wrapper<LizhiJiaojieEntity> wrapper);
	
	List<LizhiJiaojieEntity> selectListView(Pagination page,@Param("ew") Wrapper<LizhiJiaojieEntity> wrapper);
	
}

