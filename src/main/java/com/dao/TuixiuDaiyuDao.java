package com.dao;

import com.entity.TuixiuDaiyuEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 退休待遇与清算
 * 
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public interface TuixiuDaiyuDao extends BaseMapper<TuixiuDaiyuEntity> {
	
	List<TuixiuDaiyuEntity> selectList(@Param("ew") Wrapper<TuixiuDaiyuEntity> wrapper);
	
	List<TuixiuDaiyuEntity> selectListView(Pagination page,@Param("ew") Wrapper<TuixiuDaiyuEntity> wrapper);
	
}


