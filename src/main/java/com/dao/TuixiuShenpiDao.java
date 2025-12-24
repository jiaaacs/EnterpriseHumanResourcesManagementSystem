package com.dao;

import com.entity.TuixiuShenpiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 退休审批记录
 * 
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuShenpiDao extends BaseMapper<TuixiuShenpiEntity> {
	
	List<TuixiuShenpiEntity> selectList(@Param("ew") Wrapper<TuixiuShenpiEntity> wrapper);
	
	List<TuixiuShenpiEntity> selectListView(Pagination page,@Param("ew") Wrapper<TuixiuShenpiEntity> wrapper);
	
}


