package com.entity.vo;

import com.entity.TuixiuxinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 退休信息
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
public class TuixiuxinxiVO  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 员工工号
	 */
	
	private String yuangonggonghao;
		
	/**
	 * 员工姓名
	 */
	
	private String xingming;
		
	/**
	 * 所属部门
	 */
	
	private String bumen;
		
	/**
	 * 性别
	 */
	
	private String xingbie;
		
	/**
	 * 身份证号
	 */
	
	private String idCard;
		
	/**
	 * 出生日期
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date chushengriqi;
		
	/**
	 * 退休类型
	 */
	
	private String retirementType;
		
	/**
	 * 退休日期
	 */
		
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 
	private Date retirementDate;
		
	/**
	 * 审批状态
	 */
	
	private String approvalStatus;
		
	/**
	 * 工作交接状态
	 */
	
	private String handoverStatus;
				
	

	public void setYuangonggonghao(String yuangonggonghao) {
		this.yuangonggonghao = yuangonggonghao;
	}
	
	public String getYuangonggonghao() {
		return yuangonggonghao;
	}
				
	
	public void setXingming(String xingming) {
		this.xingming = xingming;
	}
	
	public String getXingming() {
		return xingming;
	}
				
	
	public void setBumen(String bumen) {
		this.bumen = bumen;
	}
	
	public String getBumen() {
		return bumen;
	}
				
	
	public void setXingbie(String xingbie) {
		this.xingbie = xingbie;
	}
	
	public String getXingbie() {
		return xingbie;
	}
				
	
	public void setIdCard(String idCard) {
		this.idCard = idCard;
	}
	
	public String getIdCard() {
		return idCard;
	}
				
	
	public void setChushengriqi(Date chushengriqi) {
		this.chushengriqi = chushengriqi;
	}
	
	public Date getChushengriqi() {
		return chushengriqi;
	}
				
	
	public void setRetirementType(String retirementType) {
		this.retirementType = retirementType;
	}
	
	public String getRetirementType() {
		return retirementType;
	}
				
	
	public void setRetirementDate(Date retirementDate) {
		this.retirementDate = retirementDate;
	}
	
	public Date getRetirementDate() {
		return retirementDate;
	}
				
	
	public void setApprovalStatus(String approvalStatus) {
		this.approvalStatus = approvalStatus;
	}
	
	public String getApprovalStatus() {
		return approvalStatus;
	}
				
	
	public void setHandoverStatus(String handoverStatus) {
		this.handoverStatus = handoverStatus;
	}
	
	public String getHandoverStatus() {
		return handoverStatus;
	}
			
}


