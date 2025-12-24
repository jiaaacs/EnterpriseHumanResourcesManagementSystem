package com.entity.model;

import com.entity.ZhiweiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 职位
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class ZhiweiModel  implements Serializable {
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
