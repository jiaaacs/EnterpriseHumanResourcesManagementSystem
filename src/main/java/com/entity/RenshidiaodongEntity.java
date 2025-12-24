package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 人事调动
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("renshidiaodong")
public class RenshidiaodongEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public RenshidiaodongEntity() {
		
	}
	
	public RenshidiaodongEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
    @TableId(type = IdType.AUTO)
    private Long id;
	/**
	 * 员工工号
	 */
					
	private String yuangonggonghao;
	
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
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：员工工号
	 */
	public void setYuangonggonghao(String yuangonggonghao) {
		this.yuangonggonghao = yuangonggonghao;
	}
	/**
	 * 获取：员工工号
	 */
	public String getYuangonggonghao() {
		return yuangonggonghao;
	}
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
