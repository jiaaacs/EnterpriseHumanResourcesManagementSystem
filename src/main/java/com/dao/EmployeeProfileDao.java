package com.dao;

import com.entity.EmployeeProfileEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

import java.util.List;
import java.util.Map;
import com.entity.vo.EmployeeProfileVO;
import com.entity.view.EmployeeProfileView;

/**
 * 员工画像
 * 
 * @author 
 * @email 
 * @date 2024-12-20
 */
@Mapper
public interface EmployeeProfileDao extends BaseMapper<EmployeeProfileEntity> {
	
	List<EmployeeProfileVO> selectListVO(@Param("ew") Wrapper<EmployeeProfileEntity> wrapper);
	
	EmployeeProfileVO selectVO(@Param("ew") Wrapper<EmployeeProfileEntity> wrapper);
	
	List<EmployeeProfileView> selectListView(@Param("ew") Wrapper<EmployeeProfileEntity> wrapper);

	List<EmployeeProfileView> selectListView(Pagination page, @Param("ew") Wrapper<EmployeeProfileEntity> wrapper);
	
	EmployeeProfileView selectView(@Param("ew") Wrapper<EmployeeProfileEntity> wrapper);
	
	/**
	 * 根据标签筛选员工画像
	 */
	@Select("SELECT * FROM employee_profile WHERE group_tag LIKE CONCAT('%', #{tag}, '%') OR detail_tags LIKE CONCAT('%', #{tag}, '%')")
	List<EmployeeProfileEntity> selectByTag(@Param("tag") String tag);
	
	/**
	 * 获取部门人才分布热力图数据
	 */
	@Select("SELECT y.bumen as department, ep.group_tag as tag, COUNT(*) as count " +
			"FROM employee_profile ep " +
			"LEFT JOIN yuangong y ON ep.yuangong_id = y.id " +
			"WHERE y.bumen IS NOT NULL AND ep.group_tag IS NOT NULL " +
			"GROUP BY y.bumen, ep.group_tag")
	List<Map<String, Object>> selectDepartmentTagDistribution();
	
	/**
	 * 获取群体标签分布统计数据
	 */
	@Select("SELECT group_tag as tag, COUNT(*) as count " +
			"FROM employee_profile " +
			"WHERE group_tag IS NOT NULL AND group_tag != '' " +
			"GROUP BY group_tag")
	List<Map<String, Object>> selectTagDistribution();
	
	/**
	 * 根据员工ID查询画像
	 */
	@Select("SELECT * FROM employee_profile WHERE yuangong_id = #{yuangongId} ORDER BY last_update_time DESC LIMIT 1")
	EmployeeProfileEntity selectByYuangongId(@Param("yuangongId") Long yuangongId);
}

