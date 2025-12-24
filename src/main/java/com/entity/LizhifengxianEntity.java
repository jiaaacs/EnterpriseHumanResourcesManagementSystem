package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.enums.IdType;

import java.math.BigDecimal;


/**
 * 离职风险
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19
 */
@TableName("lizhifengxian")
public class LizhifengxianEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LizhifengxianEntity() {
		
	}
	
	public LizhifengxianEntity(T t) {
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
	 * 关联员工表ID（yuangong.id）
	 */
					
	private Long yuangongId;
	
	/**
	 * 员工姓名
	 */
					
	private String xingming;
	
	/**
	 * 所属部门
	 */
					
	private String bumen;
	
	/**
	 * 岗位名称
	 */
					
	private String gangwei;
	
	/**
	 * 入职年限
	 */
					
	private String ruzhiNianxian;
	
	/**
	 * 离职概率（0.00-100.00）
	 */
					
	private BigDecimal lizhiGailv;
	
	/**
	 * 风险等级（高风险/中风险/低风险）
	 */
					
	private String fengxianDengji;
	
	/**
	 * 预测时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date yuceShijian;
	
	/**
	 * 预警状态（未干预/干预中/已完成）
	 */
					
	private String yujingStatus;
	
	/**
	 * 特征信息（JSON格式存储Top3关键特征）
	 */
					
	private String tezhengInfo;
	
	/**
	 * 备注
	 */
					
	private String beizhu;
	

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：关联员工表ID（yuangong.id）
	 */
	public void setYuangongId(Long yuangongId) {
		this.yuangongId = yuangongId;
	}
	/**
	 * 获取：关联员工表ID（yuangong.id）
	 */
	public Long getYuangongId() {
		return yuangongId;
	}
	/**
	 * 设置：员工姓名
	 */
	public void setXingming(String xingming) {
		this.xingming = xingming;
	}
	/**
	 * 获取：员工姓名
	 */
	public String getXingming() {
		return xingming;
	}
	/**
	 * 设置：所属部门
	 */
	public void setBumen(String bumen) {
		this.bumen = bumen;
	}
	/**
	 * 获取：所属部门
	 */
	public String getBumen() {
		return bumen;
	}
	/**
	 * 设置：岗位名称
	 */
	public void setGangwei(String gangwei) {
		this.gangwei = gangwei;
	}
	/**
	 * 获取：岗位名称
	 */
	public String getGangwei() {
		return gangwei;
	}
	/**
	 * 设置：入职年限
	 */
	public void setRuzhiNianxian(String ruzhiNianxian) {
		this.ruzhiNianxian = ruzhiNianxian;
	}
	/**
	 * 获取：入职年限
	 */
	public String getRuzhiNianxian() {
		return ruzhiNianxian;
	}
	/**
	 * 设置：离职概率（0.00-100.00）
	 */
	public void setLizhiGailv(BigDecimal lizhiGailv) {
		this.lizhiGailv = lizhiGailv;
	}
	/**
	 * 获取：离职概率（0.00-100.00）
	 */
	public BigDecimal getLizhiGailv() {
		return lizhiGailv;
	}
	/**
	 * 设置：风险等级（高风险/中风险/低风险）
	 */
	public void setFengxianDengji(String fengxianDengji) {
		this.fengxianDengji = fengxianDengji;
	}
	/**
	 * 获取：风险等级（高风险/中风险/低风险）
	 */
	public String getFengxianDengji() {
		return fengxianDengji;
	}
	/**
	 * 设置：预测时间
	 */
	public void setYuceShijian(Date yuceShijian) {
		this.yuceShijian = yuceShijian;
	}
	/**
	 * 获取：预测时间
	 */
	public Date getYuceShijian() {
		return yuceShijian;
	}
	/**
	 * 设置：预警状态（未干预/干预中/已完成）
	 */
	public void setYujingStatus(String yujingStatus) {
		this.yujingStatus = yujingStatus;
	}
	/**
	 * 获取：预警状态（未干预/干预中/已完成）
	 */
	public String getYujingStatus() {
		return yujingStatus;
	}
	/**
	 * 设置：特征信息（JSON格式存储Top3关键特征）
	 */
	public void setTezhengInfo(String tezhengInfo) {
		this.tezhengInfo = tezhengInfo;
	}
	/**
	 * 获取：特征信息（JSON格式存储Top3关键特征）
	 */
	public String getTezhengInfo() {
		return tezhengInfo;
	}
	/**
	 * 设置：备注
	 */
	public void setBeizhu(String beizhu) {
		this.beizhu = beizhu;
	}
	/**
	 * 获取：备注
	 */
	public String getBeizhu() {
		return beizhu;
	}

}

