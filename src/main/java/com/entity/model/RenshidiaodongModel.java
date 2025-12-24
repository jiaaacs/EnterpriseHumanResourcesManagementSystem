package com.entity.model;

import com.entity.RenshidiaodongEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 人事调动
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class RenshidiaodongModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 员工姓名
	 */
	
	private String yuangongxingming;
		
	/**
	 * 性别
	 */
	
	private String xingbie;
		
	/**
	 * 部门
	 */
	
	private String bumen;
		
	/**
	 * 调动类型
	 */
	
	private String diaodongleixing;
		
	/**
	 * 调动部门
	 */
	
	private String diaodongbumen;
		
	/**
	 * 调动职位
	 */
	
	private String diaodongzhiwei;
		
	/**
	 * 调动内容
	 */
	
	private String diaodongneirong;
		
	/**
	 * 调动日期
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date diaodongriqi;
				
	
	/**
	 * 设置：员工姓名
	 */
	 
	public void setYuangongxingming(String yuangongxingming) {
		this.yuangongxingming = yuangongxingming;
	}
	
	/**
	 * 获取：员工姓名
	 */
	public String getYuangongxingming() {
		return yuangongxingming;
	}
				
	
	/**
	 * 设置：性别
	 */
	 
	public void setXingbie(String xingbie) {
		this.xingbie = xingbie;
	}
	
	/**
	 * 获取：性别
	 */
	public String getXingbie() {
		return xingbie;
	}
				
	
	/**
	 * 设置：部门
	 */
	 
	public void setBumen(String bumen) {
		this.bumen = bumen;
	}
	
	/**
	 * 获取：部门
	 */
	public String getBumen() {
		return bumen;
	}
				
	
	/**
	 * 设置：调动类型
	 */
	 
	public void setDiaodongleixing(String diaodongleixing) {
		this.diaodongleixing = diaodongleixing;
	}
	
	/**
	 * 获取：调动类型
	 */
	public String getDiaodongleixing() {
		return diaodongleixing;
	}
				
	
	/**
	 * 设置：调动部门
	 */
	 
	public void setDiaodongbumen(String diaodongbumen) {
		this.diaodongbumen = diaodongbumen;
	}
	
	/**
	 * 获取：调动部门
	 */
	public String getDiaodongbumen() {
		return diaodongbumen;
	}
				
	
	/**
	 * 设置：调动职位
	 */
	 
	public void setDiaodongzhiwei(String diaodongzhiwei) {
		this.diaodongzhiwei = diaodongzhiwei;
	}
	
	/**
	 * 获取：调动职位
	 */
	public String getDiaodongzhiwei() {
		return diaodongzhiwei;
	}
				
	
	/**
	 * 设置：调动内容
	 */
	 
	public void setDiaodongneirong(String diaodongneirong) {
		this.diaodongneirong = diaodongneirong;
	}
	
	/**
	 * 获取：调动内容
	 */
	public String getDiaodongneirong() {
		return diaodongneirong;
	}
				
	
	/**
	 * 设置：调动日期
	 */
	 
	public void setDiaodongriqi(Date diaodongriqi) {
		this.diaodongriqi = diaodongriqi;
	}
	
	/**
	 * 获取：调动日期
	 */
	public Date getDiaodongriqi() {
		return diaodongriqi;
	}
			
}
