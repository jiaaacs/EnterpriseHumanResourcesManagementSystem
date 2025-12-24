package com.dao;

import com.entity.LizhiShenqingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 离职申请
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiShenqingDao extends BaseMapper<LizhiShenqingEntity> {
	
	List<LizhiShenqingEntity> selectList(@Param("ew") Wrapper<LizhiShenqingEntity> wrapper);
	
	List<LizhiShenqingEntity> selectListView(Pagination page,@Param("ew") Wrapper<LizhiShenqingEntity> wrapper);
	
}

