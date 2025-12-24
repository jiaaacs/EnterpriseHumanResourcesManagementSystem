package com.entity.view;

import com.entity.EmployeeProfileEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;

/**
 * 员工画像
 * 后端返回视图实体辅助类
 * @author 
 * @email 
 * @date 2024-12-20
 */
@TableName("employee_profile")
public class EmployeeProfileView extends EmployeeProfileEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public EmployeeProfileView(){
	}
 
 	public EmployeeProfileView(EmployeeProfileEntity employeeProfileEntity){
		try {
			org.apache.commons.beanutils.BeanUtils.copyProperties(this, employeeProfileEntity);
		} catch (Exception e) {
			e.printStackTrace();
		}
 		
	}
}



