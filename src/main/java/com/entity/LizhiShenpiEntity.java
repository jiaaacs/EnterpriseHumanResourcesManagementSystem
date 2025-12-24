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
 * 离职审批记录
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@TableName("lizhi_shenpi")
public class LizhiShenpiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LizhiShenpiEntity() {
		
	}
	
	public LizhiShenpiEntity(T t) {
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
	 * 离职申请ID（关联lizhi_shenqing）
	 */
					
	private Long lizhiId;
	
	/**
	 * 审批人ID
	 */
					
	private Long shenpiRenId;
	
	/**
	 * 审批人姓名
	 */
					
	private String shenpiRenName;
	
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
	 * 设置：离职申请ID（关联lizhi_shenqing）
	 */
	public void setLizhiId(Long lizhiId) {
		this.lizhiId = lizhiId;
	}
	/**
	 * 获取：离职申请ID（关联lizhi_shenqing）
	 */
	public Long getLizhiId() {
		return lizhiId;
	}
	/**
	 * 设置：审批人ID
	 */
	public void setShenpiRenId(Long shenpiRenId) {
		this.shenpiRenId = shenpiRenId;
	}
	/**
	 * 获取：审批人ID
	 */
	public Long getShenpiRenId() {
		return shenpiRenId;
	}
	/**
	 * 设置：审批人姓名
	 */
	public void setShenpiRenName(String shenpiRenName) {
		this.shenpiRenName = shenpiRenName;
	}
	/**
	 * 获取：审批人姓名
	 */
	public String getShenpiRenName() {
		return shenpiRenName;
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


