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
 * 退休审批记录
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
@TableName("tuixiu_shenpi")
public class TuixiuShenpiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public TuixiuShenpiEntity() {
		
	}
	
	public TuixiuShenpiEntity(T t) {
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
	 * 审批人
	 */
					
	private String shenpiRen;
	
	/**
	 * 审批结果（通过/驳回）
	 */
					
	private String shenpiJieguo;
	
	/**
	 * 审批意见
	 */
					
	private String shenpiYijian;
	
	/**
	 * 审批时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date shenpiTime;
	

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
	 * 设置：审批人
	 */
	public void setShenpiRen(String shenpiRen) {
		this.shenpiRen = shenpiRen;
	}
	/**
	 * 获取：审批人
	 */
	public String getShenpiRen() {
		return shenpiRen;
	}
	/**
	 * 设置：审批结果（通过/驳回）
	 */
	public void setShenpiJieguo(String shenpiJieguo) {
		this.shenpiJieguo = shenpiJieguo;
	}
	/**
	 * 获取：审批结果（通过/驳回）
	 */
	public String getShenpiJieguo() {
		return shenpiJieguo;
	}
	/**
	 * 设置：审批意见
	 */
	public void setShenpiYijian(String shenpiYijian) {
		this.shenpiYijian = shenpiYijian;
	}
	/**
	 * 获取：审批意见
	 */
	public String getShenpiYijian() {
		return shenpiYijian;
	}
	/**
	 * 设置：审批时间
	 */
	public void setShenpiTime(Date shenpiTime) {
		this.shenpiTime = shenpiTime;
	}
	/**
	 * 获取：审批时间
	 */
	public Date getShenpiTime() {
		return shenpiTime;
	}

}


