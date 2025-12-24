package com.entity.model;

import com.entity.BumenEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 部门
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class BumenModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 人数
	 */
	
	private String renshu;
		
	/**
	 * 主管
	 */
	
	private String zhuguan;
		
	/**
	 * 经理
	 */
	
	private String jingli;
		
	/**
	 * 部门电话
	 */
	
	private String bumendianhua;
				
	
	/**
	 * 设置：人数
	 */
	 
	public void setRenshu(String renshu) {
		this.renshu = renshu;
	}
	
	/**
	 * 获取：人数
	 */
	public String getRenshu() {
		return renshu;
	}
				
	
	/**
	 * 设置：主管
	 */
	 
	public void setZhuguan(String zhuguan) {
		this.zhuguan = zhuguan;
	}
	
	/**
	 * 获取：主管
	 */
	public String getZhuguan() {
		return zhuguan;
	}
				
	
	/**
	 * 设置：经理
	 */
	 
	public void setJingli(String jingli) {
		this.jingli = jingli;
	}
	
	/**
	 * 获取：经理
	 */
	public String getJingli() {
		return jingli;
	}
				
	
	/**
	 * 设置：部门电话
	 */
	 
	public void setBumendianhua(String bumendianhua) {
		this.bumendianhua = bumendianhua;
	}
	
	/**
	 * 获取：部门电话
	 */
	public String getBumendianhua() {
		return bumendianhua;
	}
			
}
