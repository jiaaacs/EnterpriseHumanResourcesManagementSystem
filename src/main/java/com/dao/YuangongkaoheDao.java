package com.dao;

import com.entity.YuangongkaoheEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.YuangongkaoheVO;
import com.entity.view.YuangongkaoheView;


/**
 * 员工考核
 * 
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public interface YuangongkaoheDao extends BaseMapper<YuangongkaoheEntity> {
	
	List<YuangongkaoheVO> selectListVO(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);
	
	YuangongkaoheVO selectVO(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);
	
	List<YuangongkaoheView> selectListView(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);

	List<YuangongkaoheView> selectListView(Pagination page,@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);

	
	YuangongkaoheView selectView(@Param("ew") Wrapper<YuangongkaoheEntity> wrapper);
	

}
