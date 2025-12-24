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
 * 退休信息
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@TableName("tuixiuxinxi")
public class TuixiuxinxiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public TuixiuxinxiEntity() {
		
	}
	
	public TuixiuxinxiEntity(T t) {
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
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date chushengriqi;
	
	/**
	 * 退休类型（正常退休/提前退休/延迟退休）
	 */
					
	private String retirementType;
	
	/**
	 * 退休日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date retirementDate;
	
	/**
	 * 退休申请日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date applyDate;
	
	/**
	 * 审批状态（待审批/已通过/未通过）
	 */
					
	private String approvalStatus;
	
	/**
	 * 工作交接状态
	 */
					
	private String handoverStatus;
	
	/**
	 * 备注说明
	 */
					
	private String remark;
	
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
	 * 设置：身份证号
	 */
	public void setIdCard(String idCard) {
		this.idCard = idCard;
	}
	/**
	 * 获取：身份证号
	 */
	public String getIdCard() {
		return idCard;
	}
	/**
	 * 设置：出生日期
	 */
	public void setChushengriqi(Date chushengriqi) {
		this.chushengriqi = chushengriqi;
	}
	/**
	 * 获取：出生日期
	 */
	public Date getChushengriqi() {
		return chushengriqi;
	}
	/**
	 * 设置：退休类型（正常退休/提前退休/延迟退休）
	 */
	public void setRetirementType(String retirementType) {
		this.retirementType = retirementType;
	}
	/**
	 * 获取：退休类型（正常退休/提前退休/延迟退休）
	 */
	public String getRetirementType() {
		return retirementType;
	}
	/**
	 * 设置：退休日期
	 */
	public void setRetirementDate(Date retirementDate) {
		this.retirementDate = retirementDate;
	}
	/**
	 * 获取：退休日期
	 */
	public Date getRetirementDate() {
		return retirementDate;
	}
	/**
	 * 设置：退休申请日期
	 */
	public void setApplyDate(Date applyDate) {
		this.applyDate = applyDate;
	}
	/**
	 * 获取：退休申请日期
	 */
	public Date getApplyDate() {
		return applyDate;
	}
	/**
	 * 设置：审批状态（待审批/已通过/未通过）
	 */
	public void setApprovalStatus(String approvalStatus) {
		this.approvalStatus = approvalStatus;
	}
	/**
	 * 获取：审批状态（待审批/已通过/未通过）
	 */
	public String getApprovalStatus() {
		return approvalStatus;
	}
	/**
	 * 设置：工作交接状态
	 */
	public void setHandoverStatus(String handoverStatus) {
		this.handoverStatus = handoverStatus;
	}
	/**
	 * 获取：工作交接状态
	 */
	public String getHandoverStatus() {
		return handoverStatus;
	}
	/**
	 * 设置：备注说明
	 */
	public void setRemark(String remark) {
		this.remark = remark;
	}
	/**
	 * 获取：备注说明
	 */
	public String getRemark() {
		return remark;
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
