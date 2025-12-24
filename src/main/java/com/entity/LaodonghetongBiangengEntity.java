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
 * 劳动合同变更
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
@TableName("laodonghetong_biangeng")
public class LaodonghetongBiangengEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LaodonghetongBiangengEntity() {
		
	}
	
	public LaodonghetongBiangengEntity(T t) {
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
	 * 合同ID（关联laodonghetong表）
	 */
					
	private Long hetongId;
	
	/**
	 * 变更类型（续签/终止/其他）
	 */
					
	private String biangengType;
	
	/**
	 * 变更原因
	 */
					
	private String biangengReason;
	
	/**
	 * 变更日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date biangengDate;
	
	/**
	 * 变更内容
	 */
					
	private String biangengContent;
	
	/**
	 * 创建人ID（关联user表）
	 */
					
	private Long creatorId;
	
	/**
	 * 创建时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date createTime;
	

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：合同ID（关联laodonghetong表）
	 */
	public void setHetongId(Long hetongId) {
		this.hetongId = hetongId;
	}
	/**
	 * 获取：合同ID（关联laodonghetong表）
	 */
	public Long getHetongId() {
		return hetongId;
	}
	/**
	 * 设置：变更类型（续签/终止/其他）
	 */
	public void setBiangengType(String biangengType) {
		this.biangengType = biangengType;
	}
	/**
	 * 获取：变更类型（续签/终止/其他）
	 */
	public String getBiangengType() {
		return biangengType;
	}
	/**
	 * 设置：变更原因
	 */
	public void setBiangengReason(String biangengReason) {
		this.biangengReason = biangengReason;
	}
	/**
	 * 获取：变更原因
	 */
	public String getBiangengReason() {
		return biangengReason;
	}
	/**
	 * 设置：变更日期
	 */
	public void setBiangengDate(Date biangengDate) {
		this.biangengDate = biangengDate;
	}
	/**
	 * 获取：变更日期
	 */
	public Date getBiangengDate() {
		return biangengDate;
	}
	/**
	 * 设置：变更内容
	 */
	public void setBiangengContent(String biangengContent) {
		this.biangengContent = biangengContent;
	}
	/**
	 * 获取：变更内容
	 */
	public String getBiangengContent() {
		return biangengContent;
	}
	/**
	 * 设置：创建人ID（关联user表）
	 */
	public void setCreatorId(Long creatorId) {
		this.creatorId = creatorId;
	}
	/**
	 * 获取：创建人ID（关联user表）
	 */
	public Long getCreatorId() {
		return creatorId;
	}
	/**
	 * 设置：创建时间
	 */
	public void setCreateTime(Date createTime) {
		this.createTime = createTime;
	}
	/**
	 * 获取：创建时间
	 */
	public Date getCreateTime() {
		return createTime;
	}

}


