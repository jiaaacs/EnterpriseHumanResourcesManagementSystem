package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.EmployeeProfileEntity;
import com.entity.vo.EmployeeProfileVO;
import com.entity.view.EmployeeProfileView;

import java.util.List;
import java.util.Map;

/**
 * 员工画像
 *
 * @author 
 * @email 
 * @date 2024-12-20
 */
public interface EmployeeProfileService extends IService<EmployeeProfileEntity> {
	
	PageUtils queryPage(Map<String, Object> params, Wrapper<EmployeeProfileEntity> wrapper);
	
	List<EmployeeProfileVO> selectListVO(Wrapper<EmployeeProfileEntity> wrapper);
	
	EmployeeProfileVO selectVO(Wrapper<EmployeeProfileEntity> wrapper);
	
	List<EmployeeProfileView> selectListView(Wrapper<EmployeeProfileEntity> wrapper);
	
	EmployeeProfileView selectView(Wrapper<EmployeeProfileEntity> wrapper);
	
	/**
	 * 根据标签筛选员工画像
	 */
	List<EmployeeProfileEntity> selectByTag(String tag);
	
	/**
	 * 触发模型训练（手动触发）
	 */
	boolean trainModel();
	
	/**
	 * 更新所有员工画像（使用现有模型预测）
	 */
	boolean updateAllProfiles();
	
	/**
	 * 更新单个员工画像
	 */
	boolean updateProfile(Long yuangongId);
	
	/**
	 * 获取部门人才分布热力图数据
	 */
	Map<String, Object> getDepartmentHeatmapData();
	
	/**
	 * 获取群体标签分布统计数据
	 */
	Map<String, Integer> getTagDistribution();
	
	/**
	 * 获取员工画像详情（包含员工基本信息）
	 */
	Map<String, Object> getProfileDetail(Long id);
}

