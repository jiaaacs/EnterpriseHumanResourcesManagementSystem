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


/**
 * 离职工作交接
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@TableName("lizhi_jiaojie")
public class LizhiJiaojieEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LizhiJiaojieEntity() {
		
	}
	
	public LizhiJiaojieEntity(T t) {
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
	 * 离职申请ID
	 */
					
	private Long lizhiId;
	
	/**
	 * 工作交接内容说明
	 */
					
	private String jiaojieContent;
	
	/**
	 * 交接接收人
	 */
					
	private String jiaojieRen;
	
	/**
	 * 交接完成日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date jiaojieDate;
	
	/**
	 * 交接状态（未完成/已完成）
	 */
					
	private String jiaojieStatus;
	
	/**
	 * 备注
	 */
					
	private String remark;
	

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：离职申请ID
	 */
	public void setLizhiId(Long lizhiId) {
		this.lizhiId = lizhiId;
	}
	/**
	 * 获取：离职申请ID
	 */
	public Long getLizhiId() {
		return lizhiId;
	}
	/**
	 * 设置：工作交接内容说明
	 */
	public void setJiaojieContent(String jiaojieContent) {
		this.jiaojieContent = jiaojieContent;
	}
	/**
	 * 获取：工作交接内容说明
	 */
	public String getJiaojieContent() {
		return jiaojieContent;
	}
	/**
	 * 设置：交接接收人
	 */
	public void setJiaojieRen(String jiaojieRen) {
		this.jiaojieRen = jiaojieRen;
	}
	/**
	 * 获取：交接接收人
	 */
	public String getJiaojieRen() {
		return jiaojieRen;
	}
	/**
	 * 设置：交接完成日期
	 */
	public void setJiaojieDate(Date jiaojieDate) {
		this.jiaojieDate = jiaojieDate;
	}
	/**
	 * 获取：交接完成日期
	 */
	public Date getJiaojieDate() {
		return jiaojieDate;
	}
	/**
	 * 设置：交接状态（未完成/已完成）
	 */
	public void setJiaojieStatus(String jiaojieStatus) {
		this.jiaojieStatus = jiaojieStatus;
	}
	/**
	 * 获取：交接状态（未完成/已完成）
	 */
	public String getJiaojieStatus() {
		return jiaojieStatus;
	}
	/**
	 * 设置：备注
	 */
	public void setRemark(String remark) {
		this.remark = remark;
	}
	/**
	 * 获取：备注
	 */
	public String getRemark() {
		return remark;
	}

}


