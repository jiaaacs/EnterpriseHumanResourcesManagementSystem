package com.dao;

import com.entity.GanyufanganEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;


/**
 * 干预方案
 * 
 * @author 
 * @email 
 * @date 2024-12-19
 */
public interface GanyufanganDao extends BaseMapper<GanyufanganEntity> {
	
	List<GanyufanganEntity> selectListView(@Param("ew") Wrapper<GanyufanganEntity> wrapper);

	List<GanyufanganEntity> selectListView(Pagination page,@Param("ew") Wrapper<GanyufanganEntity> wrapper);
	
}

