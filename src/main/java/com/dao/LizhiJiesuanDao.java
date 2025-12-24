package com.dao;

import com.entity.LizhiJiesuanEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 离职薪资与社保结算
 * 
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
public interface LizhiJiesuanDao extends BaseMapper<LizhiJiesuanEntity> {
	
	List<LizhiJiesuanEntity> selectList(@Param("ew") Wrapper<LizhiJiesuanEntity> wrapper);
	
	List<LizhiJiesuanEntity> selectListView(Pagination page,@Param("ew") Wrapper<LizhiJiesuanEntity> wrapper);
	
}

