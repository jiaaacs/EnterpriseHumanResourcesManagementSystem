package com.dao;

import com.entity.LizhiShenpiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 离职审批记录
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiShenpiDao extends BaseMapper<LizhiShenpiEntity> {
	
	List<LizhiShenpiEntity> selectList(@Param("ew") Wrapper<LizhiShenpiEntity> wrapper);
	
	List<LizhiShenpiEntity> selectListView(Pagination page,@Param("ew") Wrapper<LizhiShenpiEntity> wrapper);
	
}

