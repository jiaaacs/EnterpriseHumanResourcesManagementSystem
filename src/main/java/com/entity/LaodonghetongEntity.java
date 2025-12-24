package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 劳动合同
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
@TableName("laodonghetong")
public class LaodonghetongEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LaodonghetongEntity() {
		
	}
	
	public LaodonghetongEntity(T t) {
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
	 * 员工ID（关联yuangong表）
	 */
					
	private Long yuangongId;
	
	/**
	 * 合同类型（固定期限/无固定期限）
	 */
					
	private String hetongType;
	
	/**
	 * 合同编号
	 */
					
	private String hetongNum;
	
	/**
	 * 合同生效日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date startDate;
	
	/**
	 * 合同到期日期（无固定期限则为NULL）
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date endDate;
	
	/**
	 * 试用期（月）
	 */
					
	private Integer shiyongqi;
	
	/**
	 * 合同约定薪资
	 */
					
	private BigDecimal hetongSalary;
	
	/**
	 * 合同文件路径（关联wenjianxinxi表）
	 */
					
	private String hetongFile;
	
	/**
	 * 续签状态（未续签/已续签/到期终止）
	 */
					
	private String renewalStatus;
	
	/**
	 * 到期预警（0=未预警，1=已预警）
	 */
					
	private Integer warningStatus;
	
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
	
	/**
	 * 更新时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date updateTime;
	

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：员工ID（关联yuangong表）
	 */
	public void setYuangongId(Long yuangongId) {
		this.yuangongId = yuangongId;
	}
	/**
	 * 获取：员工ID（关联yuangong表）
	 */
	public Long getYuangongId() {
		return yuangongId;
	}
	/**
	 * 设置：合同类型（固定期限/无固定期限）
	 */
	public void setHetongType(String hetongType) {
		this.hetongType = hetongType;
	}
	/**
	 * 获取：合同类型（固定期限/无固定期限）
	 */
	public String getHetongType() {
		return hetongType;
	}
	/**
	 * 设置：合同编号
	 */
	public void setHetongNum(String hetongNum) {
		this.hetongNum = hetongNum;
	}
	/**
	 * 获取：合同编号
	 */
	public String getHetongNum() {
		return hetongNum;
	}
	/**
	 * 设置：合同生效日期
	 */
	public void setStartDate(Date startDate) {
		this.startDate = startDate;
	}
	/**
	 * 获取：合同生效日期
	 */
	public Date getStartDate() {
		return startDate;
	}
	/**
	 * 设置：合同到期日期（无固定期限则为NULL）
	 */
	public void setEndDate(Date endDate) {
		this.endDate = endDate;
	}
	/**
	 * 获取：合同到期日期（无固定期限则为NULL）
	 */
	public Date getEndDate() {
		return endDate;
	}
	/**
	 * 设置：试用期（月）
	 */
	public void setShiyongqi(Integer shiyongqi) {
		this.shiyongqi = shiyongqi;
	}
	/**
	 * 获取：试用期（月）
	 */
	public Integer getShiyongqi() {
		return shiyongqi;
	}
	/**
	 * 设置：合同约定薪资
	 */
	public void setHetongSalary(BigDecimal hetongSalary) {
		this.hetongSalary = hetongSalary;
	}
	/**
	 * 获取：合同约定薪资
	 */
	public BigDecimal getHetongSalary() {
		return hetongSalary;
	}
	/**
	 * 设置：合同文件路径（关联wenjianxinxi表）
	 */
	public void setHetongFile(String hetongFile) {
		this.hetongFile = hetongFile;
	}
	/**
	 * 获取：合同文件路径（关联wenjianxinxi表）
	 */
	public String getHetongFile() {
		return hetongFile;
	}
	/**
	 * 设置：续签状态（未续签/已续签/到期终止）
	 */
	public void setRenewalStatus(String renewalStatus) {
		this.renewalStatus = renewalStatus;
	}
	/**
	 * 获取：续签状态（未续签/已续签/到期终止）
	 */
	public String getRenewalStatus() {
		return renewalStatus;
	}
	/**
	 * 设置：到期预警（0=未预警，1=已预警）
	 */
	public void setWarningStatus(Integer warningStatus) {
		this.warningStatus = warningStatus;
	}
	/**
	 * 获取：到期预警（0=未预警，1=已预警）
	 */
	public Integer getWarningStatus() {
		return warningStatus;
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
	/**
	 * 设置：更新时间
	 */
	public void setUpdateTime(Date updateTime) {
		this.updateTime = updateTime;
	}
	/**
	 * 获取：更新时间
	 */
	public Date getUpdateTime() {
		return updateTime;
	}

}


