package com.entity.vo;

import com.entity.ZhiweiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 职位
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class ZhiweiVO  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 职位职责
	 */
	
	private String zhiweizhize;
		
	/**
	 * 要求
	 */
	
	private String yaoqiu;
				
	
	/**
	 * 设置：职位职责
	 */
	 
	public void setZhiweizhize(String zhiweizhize) {
		this.zhiweizhize = zhiweizhize;
	}
	
	/**
	 * 获取：职位职责
	 */
	public String getZhiweizhize() {
		return zhiweizhize;
	}
				
	
	/**
	 * 设置：要求
	 */
	 
	public void setYaoqiu(String yaoqiu) {
		this.yaoqiu = yaoqiu;
	}
	
	/**
	 * 获取：要求
	 */
	public String getYaoqiu() {
		return yaoqiu;
	}
			
}
