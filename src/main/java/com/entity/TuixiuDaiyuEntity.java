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
 * 退休待遇与清算
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
@TableName("tuixiu_daiyu")
public class TuixiuDaiyuEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public TuixiuDaiyuEntity() {
		
	}
	
	public TuixiuDaiyuEntity(T t) {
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
	 * 退休ID（关联tuixiuxinxi）
	 */
					
	private Long tuixiuId;
	
	/**
	 * 养老金基数
	 */
					
	private BigDecimal yanglaojinBase;
	
	/**
	 * 月养老金
	 */
					
	private BigDecimal yanglaojinMonthly;
	
	/**
	 * 医疗保险状态
	 */
					
	private String yiliaoStatus;
	
	/**
	 * 社保清算状态
	 */
					
	private String shebaoClearStatus;
	
	/**
	 * 公积金清算状态
	 */
					
	private String gongjijinClearStatus;
	
	/**
	 * 清算完成日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date clearDate;
	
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
	 * 设置：退休ID（关联tuixiuxinxi）
	 */
	public void setTuixiuId(Long tuixiuId) {
		this.tuixiuId = tuixiuId;
	}
	/**
	 * 获取：退休ID（关联tuixiuxinxi）
	 */
	public Long getTuixiuId() {
		return tuixiuId;
	}
	/**
	 * 设置：养老金基数
	 */
	public void setYanglaojinBase(BigDecimal yanglaojinBase) {
		this.yanglaojinBase = yanglaojinBase;
	}
	/**
	 * 获取：养老金基数
	 */
	public BigDecimal getYanglaojinBase() {
		return yanglaojinBase;
	}
	/**
	 * 设置：月养老金
	 */
	public void setYanglaojinMonthly(BigDecimal yanglaojinMonthly) {
		this.yanglaojinMonthly = yanglaojinMonthly;
	}
	/**
	 * 获取：月养老金
	 */
	public BigDecimal getYanglaojinMonthly() {
		return yanglaojinMonthly;
	}
	/**
	 * 设置：医疗保险状态
	 */
	public void setYiliaoStatus(String yiliaoStatus) {
		this.yiliaoStatus = yiliaoStatus;
	}
	/**
	 * 获取：医疗保险状态
	 */
	public String getYiliaoStatus() {
		return yiliaoStatus;
	}
	/**
	 * 设置：社保清算状态
	 */
	public void setShebaoClearStatus(String shebaoClearStatus) {
		this.shebaoClearStatus = shebaoClearStatus;
	}
	/**
	 * 获取：社保清算状态
	 */
	public String getShebaoClearStatus() {
		return shebaoClearStatus;
	}
	/**
	 * 设置：公积金清算状态
	 */
	public void setGongjijinClearStatus(String gongjijinClearStatus) {
		this.gongjijinClearStatus = gongjijinClearStatus;
	}
	/**
	 * 获取：公积金清算状态
	 */
	public String getGongjijinClearStatus() {
		return gongjijinClearStatus;
	}
	/**
	 * 设置：清算完成日期
	 */
	public void setClearDate(Date clearDate) {
		this.clearDate = clearDate;
	}
	/**
	 * 获取：清算完成日期
	 */
	public Date getClearDate() {
		return clearDate;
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


