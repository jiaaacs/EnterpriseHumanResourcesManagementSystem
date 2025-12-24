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
 * 离职申请
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@TableName("lizhi_shenqing")
public class LizhiShenqingEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LizhiShenqingEntity() {
		
	}
	
	public LizhiShenqingEntity(T t) {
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
	 * 职位
	 */
					
	private String zhiwei;
	
	/**
	 * 离职类型（主动离职/辞退/合同到期/试用期不通过）
	 */
					
	private String lizhiType;
	
	/**
	 * 离职原因说明
	 */
					
	private String lizhiReason;
	
	/**
	 * 离职申请日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date applyDate;
	
	/**
	 * 计划离职日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date planLizhiDate;
	
	/**
	 * 审批状态（待审批/已通过/已驳回）
	 */
					
	private String approvalStatus;
	
	/**
	 * 工作交接状态（未交接/已交接）
	 */
					
	private String handoverStatus;
	
	/**
	 * 最终状态（流程中/已完成/已取消）
	 */
					
	private String finalStatus;
	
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
	 * 设置：职位
	 */
	public void setZhiwei(String zhiwei) {
		this.zhiwei = zhiwei;
	}
	/**
	 * 获取：职位
	 */
	public String getZhiwei() {
		return zhiwei;
	}
	/**
	 * 设置：离职类型（主动离职/辞退/合同到期/试用期不通过）
	 */
	public void setLizhiType(String lizhiType) {
		this.lizhiType = lizhiType;
	}
	/**
	 * 获取：离职类型（主动离职/辞退/合同到期/试用期不通过）
	 */
	public String getLizhiType() {
		return lizhiType;
	}
	/**
	 * 设置：离职原因说明
	 */
	public void setLizhiReason(String lizhiReason) {
		this.lizhiReason = lizhiReason;
	}
	/**
	 * 获取：离职原因说明
	 */
	public String getLizhiReason() {
		return lizhiReason;
	}
	/**
	 * 设置：离职申请日期
	 */
	public void setApplyDate(Date applyDate) {
		this.applyDate = applyDate;
	}
	/**
	 * 获取：离职申请日期
	 */
	public Date getApplyDate() {
		return applyDate;
	}
	/**
	 * 设置：计划离职日期
	 */
	public void setPlanLizhiDate(Date planLizhiDate) {
		this.planLizhiDate = planLizhiDate;
	}
	/**
	 * 获取：计划离职日期
	 */
	public Date getPlanLizhiDate() {
		return planLizhiDate;
	}
	/**
	 * 设置：审批状态（待审批/已通过/已驳回）
	 */
	public void setApprovalStatus(String approvalStatus) {
		this.approvalStatus = approvalStatus;
	}
	/**
	 * 获取：审批状态（待审批/已通过/已驳回）
	 */
	public String getApprovalStatus() {
		return approvalStatus;
	}
	/**
	 * 设置：工作交接状态（未交接/已交接）
	 */
	public void setHandoverStatus(String handoverStatus) {
		this.handoverStatus = handoverStatus;
	}
	/**
	 * 获取：工作交接状态（未交接/已交接）
	 */
	public String getHandoverStatus() {
		return handoverStatus;
	}
	/**
	 * 设置：最终状态（流程中/已完成/已取消）
	 */
	public void setFinalStatus(String finalStatus) {
		this.finalStatus = finalStatus;
	}
	/**
	 * 获取：最终状态（流程中/已完成/已取消）
	 */
	public String getFinalStatus() {
		return finalStatus;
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


