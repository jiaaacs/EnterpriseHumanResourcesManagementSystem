package com.dao;

import com.entity.DakadengjiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DakadengjiVO;
import com.entity.view.DakadengjiView;


/**
 * 打卡登记
 * 
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface DakadengjiDao extends BaseMapper<DakadengjiEntity> {
	
	List<DakadengjiVO> selectListVO(@Param("ew") Wrapper<DakadengjiEntity> wrapper);
	
	DakadengjiVO selectVO(@Param("ew") Wrapper<DakadengjiEntity> wrapper);
	
	List<DakadengjiView> selectListView(@Param("ew") Wrapper<DakadengjiEntity> wrapper);

	List<DakadengjiView> selectListView(Pagination page,@Param("ew") Wrapper<DakadengjiEntity> wrapper);

	
	DakadengjiView selectView(@Param("ew") Wrapper<DakadengjiEntity> wrapper);
	

}
