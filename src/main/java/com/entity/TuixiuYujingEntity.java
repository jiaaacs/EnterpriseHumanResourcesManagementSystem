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
 * 退休预警
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
@TableName("tuixiu_yujing")
public class TuixiuYujingEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public TuixiuYujingEntity() {
		
	}
	
	public TuixiuYujingEntity(T t) {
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
	 * 员工ID
	 */
					
	private Long yuangongId;
	
	/**
	 * 预计退休日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date predictRetirementDate;
	
	/**
	 * 预警触发日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date warningTime;
	
	/**
	 * 预警级别（提前3年/1年/半年）
	 */
					
	private String warningLevel;
	
	/**
	 * 是否已处理（0=否，1=是）
	 */
					
	private Integer handled;
	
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
	 * 设置：员工ID
	 */
	public void setYuangongId(Long yuangongId) {
		this.yuangongId = yuangongId;
	}
	/**
	 * 获取：员工ID
	 */
	public Long getYuangongId() {
		return yuangongId;
	}
	/**
	 * 设置：预计退休日期
	 */
	public void setPredictRetirementDate(Date predictRetirementDate) {
		this.predictRetirementDate = predictRetirementDate;
	}
	/**
	 * 获取：预计退休日期
	 */
	public Date getPredictRetirementDate() {
		return predictRetirementDate;
	}
	/**
	 * 设置：预警触发日期
	 */
	public void setWarningTime(Date warningTime) {
		this.warningTime = warningTime;
	}
	/**
	 * 获取：预警触发日期
	 */
	public Date getWarningTime() {
		return warningTime;
	}
	/**
	 * 设置：预警级别（提前3年/1年/半年）
	 */
	public void setWarningLevel(String warningLevel) {
		this.warningLevel = warningLevel;
	}
	/**
	 * 获取：预警级别（提前3年/1年/半年）
	 */
	public String getWarningLevel() {
		return warningLevel;
	}
	/**
	 * 设置：是否已处理（0=否，1=是）
	 */
	public void setHandled(Integer handled) {
		this.handled = handled;
	}
	/**
	 * 获取：是否已处理（0=否，1=是）
	 */
	public Integer getHandled() {
		return handled;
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


