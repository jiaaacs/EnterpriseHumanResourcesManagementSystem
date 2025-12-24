package com.service.impl;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.EmployeeProfileDao;
import com.entity.EmployeeProfileEntity;
import com.entity.YuangongEntity;
import com.entity.vo.EmployeeProfileVO;
import com.entity.view.EmployeeProfileView;
import com.service.EmployeeProfileService;
import com.service.YuangongService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.util.*;

/**
 * 员工画像
 *
 * @author 
 * @email 
 * @date 2024-12-20
 */
@Service("employeeProfileService")
public class EmployeeProfileServiceImpl extends ServiceImpl<EmployeeProfileDao, EmployeeProfileEntity> implements EmployeeProfileService {
	
	@Autowired
	private EmployeeProfileDao employeeProfileDao;
	
	@Autowired
	private YuangongService yuangongService;
	
	@Override
	public List<EmployeeProfileEntity> selectByTag(String tag) {
		return employeeProfileDao.selectByTag(tag);
	}
	
	@Override
	public boolean trainModel() {
		try {
			// 获取项目根目录
			String projectRoot = System.getProperty("user.dir");
			String pythonScript = projectRoot + "\\python-ml\\models\\trainer.py";
			
			// 调用Python脚本
			ProcessBuilder pb = new ProcessBuilder(
				"python",  // 使用系统PATH中的python
				pythonScript
			);
			pb.directory(new java.io.File(projectRoot));
			
			Process process = pb.start();
			
			// 读取输出
			BufferedReader reader = new BufferedReader(
				new InputStreamReader(process.getInputStream(), "UTF-8")
			);
			String line;
			while ((line = reader.readLine()) != null) {
				System.out.println("[Python训练] " + line);
			}
			
			// 读取错误输出
			BufferedReader errorReader = new BufferedReader(
				new InputStreamReader(process.getErrorStream(), "UTF-8")
			);
			while ((line = errorReader.readLine()) != null) {
				System.err.println("[Python训练错误] " + line);
			}
			
			int exitCode = process.waitFor();
			return exitCode == 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	@Override
	public boolean updateAllProfiles() {
		try {
			// 获取项目根目录
			String projectRoot = System.getProperty("user.dir");
			String pythonScript = projectRoot + "\\python-ml\\models\\predict.py";
			
			// 调用Python预测脚本
			ProcessBuilder pb = new ProcessBuilder(
				"python",
				pythonScript,
				"--mode", "all"  // 更新所有员工
			);
			pb.directory(new java.io.File(projectRoot));
			
			Process process = pb.start();
			
			// 读取输出
			BufferedReader reader = new BufferedReader(
				new InputStreamReader(process.getInputStream(), "UTF-8")
			);
			String line;
			while ((line = reader.readLine()) != null) {
				System.out.println("[Python预测] " + line);
			}
			
			// 读取错误输出
			BufferedReader errorReader = new BufferedReader(
				new InputStreamReader(process.getErrorStream(), "UTF-8")
			);
			while ((line = errorReader.readLine()) != null) {
				System.err.println("[Python预测错误] " + line);
			}
			
			int exitCode = process.waitFor();
			return exitCode == 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	@Override
	public boolean updateProfile(Long yuangongId) {
		try {
			// 获取项目根目录
			String projectRoot = System.getProperty("user.dir");
			String pythonScript = projectRoot + "\\python-ml\\models\\predict.py";
			
			// 调用Python预测脚本
			ProcessBuilder pb = new ProcessBuilder(
				"python",
				pythonScript,
				"--mode", "single",
				"--yuangong_id", yuangongId.toString()
			);
			pb.directory(new java.io.File(projectRoot));
			
			Process process = pb.start();
			
			// 读取输出
			BufferedReader reader = new BufferedReader(
				new InputStreamReader(process.getInputStream(), "UTF-8")
			);
			String line;
			while ((line = reader.readLine()) != null) {
				System.out.println("[Python预测] " + line);
			}
			
			int exitCode = process.waitFor();
			return exitCode == 0;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}
	
	@Override
	public Map<String, Object> getDepartmentHeatmapData() {
		List<Map<String, Object>> data = employeeProfileDao.selectDepartmentTagDistribution();
		
		// 构建热力图数据格式
		Map<String, Object> result = new HashMap<>();
		result.put("data", data);
		
		// 提取所有部门和标签
		Set<String> departments = new HashSet<>();
		Set<String> tags = new HashSet<>();
		for (Map<String, Object> item : data) {
			departments.add((String) item.get("department"));
			tags.add((String) item.get("tag"));
		}
		
		result.put("departments", new ArrayList<>(departments));
		result.put("tags", new ArrayList<>(tags));
		
		return result;
	}
	
	@Override
	public Map<String, Integer> getTagDistribution() {
		try {
			List<Map<String, Object>> data = employeeProfileDao.selectTagDistribution();
			System.out.println("[标签分布] 查询到的原始数据: " + data);
			
			Map<String, Integer> result = new HashMap<>();
			
			if (data != null && !data.isEmpty()) {
				for (Map<String, Object> item : data) {
					String tag = (String) item.get("tag");
					Object countObj = item.get("count");
					int count = 0;
					if (countObj instanceof Number) {
						count = ((Number) countObj).intValue();
					} else if (countObj != null) {
						try {
							count = Integer.parseInt(countObj.toString());
						} catch (NumberFormatException e) {
							count = 0;
						}
					}
					if (tag != null && !tag.isEmpty()) {
						result.put(tag, count);
						System.out.println("[标签分布] 添加标签: " + tag + " = " + count);
					}
				}
			} else {
				System.out.println("[标签分布] 查询结果为空，数据库中可能没有标签数据");
			}
			
			System.out.println("[标签分布] 最终返回结果: " + result);
			return result;
		} catch (Exception e) {
			System.err.println("[标签分布] 查询出错: " + e.getMessage());
			e.printStackTrace();
			return new HashMap<>();
		}
	}
	
	@Override
	public Map<String, Object> getProfileDetail(Long id) {
		EmployeeProfileEntity profile = employeeProfileDao.selectById(id);
		if (profile == null) {
			return null;
		}
		
		Map<String, Object> result = new HashMap<>();
		result.put("profile", profile);
		
		// 获取员工基本信息
		if (profile.getYuangongId() != null) {
			YuangongEntity<?> yuangong = yuangongService.selectById(profile.getYuangongId());
			result.put("yuangong", yuangong);
		}
		
		return result;
	}
	
	@Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<EmployeeProfileEntity> wrapper) {
		Page<EmployeeProfileView> page = new Query<EmployeeProfileView>(params).getPage();
		page.setRecords(baseMapper.selectListView(page, wrapper));
		PageUtils pageUtil = new PageUtils(page);
		return pageUtil;
	}
	
	@Override
	public List<EmployeeProfileVO> selectListVO(Wrapper<EmployeeProfileEntity> wrapper) {
		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public EmployeeProfileVO selectVO(Wrapper<EmployeeProfileEntity> wrapper) {
		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<EmployeeProfileView> selectListView(Wrapper<EmployeeProfileEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}
	
	@Override
	public EmployeeProfileView selectView(Wrapper<EmployeeProfileEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}
}

