package com.dao;

import com.entity.TuixiuYujingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 退休预警
 * 
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuYujingDao extends BaseMapper<TuixiuYujingEntity> {
	
	List<TuixiuYujingEntity> selectList(@Param("ew") Wrapper<TuixiuYujingEntity> wrapper);
	
	List<TuixiuYujingEntity> selectListView(Pagination page,@Param("ew") Wrapper<TuixiuYujingEntity> wrapper);
	
}


