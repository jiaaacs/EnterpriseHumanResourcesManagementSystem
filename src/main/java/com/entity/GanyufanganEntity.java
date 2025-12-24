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
 * 干预方案
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19
 */
@TableName("ganyufangan")
public class GanyufanganEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public GanyufanganEntity() {
		
	}
	
	public GanyufanganEntity(T t) {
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
	 * 关联风险记录ID（lizhifengxian.id）
	 */
					
	private Long fengxianId;
	
	/**
	 * 关联员工表ID（yuangong.id）
	 */
					
	private Long yuangongId;
	
	/**
	 * 员工姓名
	 */
					
	private String xingming;
	
	/**
	 * 所属部门
	 */
					
	private String bumen;
	
	/**
	 * 风险等级
	 */
					
	private String fengxianDengji;
	
	/**
	 * 方案类型（薪资调整/岗位晋升/福利优化/其他）
	 */
					
	private String fanganType;
	
	/**
	 * 方案内容
	 */
					
	private String fanganNeirong;
	
	/**
	 * 预期目标
	 */
					
	private String yuqiMubiao;
	
	/**
	 * 执行时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date zhixingShijian;
	
	/**
	 * 负责人
	 */
					
	private String fuzeren;
	
	/**
	 * 执行状态（待执行/执行中/已完成/执行失败）
	 */
					
	private String zhixingStatus;
	
	/**
	 * 创建时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date chuangjianShijian;
	
	/**
	 * 备注
	 */
					
	private String beizhu;
	

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：关联风险记录ID（lizhifengxian.id）
	 */
	public void setFengxianId(Long fengxianId) {
		this.fengxianId = fengxianId;
	}
	/**
	 * 获取：关联风险记录ID（lizhifengxian.id）
	 */
	public Long getFengxianId() {
		return fengxianId;
	}
	/**
	 * 设置：关联员工表ID（yuangong.id）
	 */
	public void setYuangongId(Long yuangongId) {
		this.yuangongId = yuangongId;
	}
	/**
	 * 获取：关联员工表ID（yuangong.id）
	 */
	public Long getYuangongId() {
		return yuangongId;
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
	 * 设置：风险等级
	 */
	public void setFengxianDengji(String fengxianDengji) {
		this.fengxianDengji = fengxianDengji;
	}
	/**
	 * 获取：风险等级
	 */
	public String getFengxianDengji() {
		return fengxianDengji;
	}
	/**
	 * 设置：方案类型（薪资调整/岗位晋升/福利优化/其他）
	 */
	public void setFanganType(String fanganType) {
		this.fanganType = fanganType;
	}
	/**
	 * 获取：方案类型（薪资调整/岗位晋升/福利优化/其他）
	 */
	public String getFanganType() {
		return fanganType;
	}
	/**
	 * 设置：方案内容
	 */
	public void setFanganNeirong(String fanganNeirong) {
		this.fanganNeirong = fanganNeirong;
	}
	/**
	 * 获取：方案内容
	 */
	public String getFanganNeirong() {
		return fanganNeirong;
	}
	/**
	 * 设置：预期目标
	 */
	public void setYuqiMubiao(String yuqiMubiao) {
		this.yuqiMubiao = yuqiMubiao;
	}
	/**
	 * 获取：预期目标
	 */
	public String getYuqiMubiao() {
		return yuqiMubiao;
	}
	/**
	 * 设置：执行时间
	 */
	public void setZhixingShijian(Date zhixingShijian) {
		this.zhixingShijian = zhixingShijian;
	}
	/**
	 * 获取：执行时间
	 */
	public Date getZhixingShijian() {
		return zhixingShijian;
	}
	/**
	 * 设置：负责人
	 */
	public void setFuzeren(String fuzeren) {
		this.fuzeren = fuzeren;
	}
	/**
	 * 获取：负责人
	 */
	public String getFuzeren() {
		return fuzeren;
	}
	/**
	 * 设置：执行状态（待执行/执行中/已完成/执行失败）
	 */
	public void setZhixingStatus(String zhixingStatus) {
		this.zhixingStatus = zhixingStatus;
	}
	/**
	 * 获取：执行状态（待执行/执行中/已完成/执行失败）
	 */
	public String getZhixingStatus() {
		return zhixingStatus;
	}
	/**
	 * 设置：创建时间
	 */
	public void setChuangjianShijian(Date chuangjianShijian) {
		this.chuangjianShijian = chuangjianShijian;
	}
	/**
	 * 获取：创建时间
	 */
	public Date getChuangjianShijian() {
		return chuangjianShijian;
	}
	/**
	 * 设置：备注
	 */
	public void setBeizhu(String beizhu) {
		this.beizhu = beizhu;
	}
	/**
	 * 获取：备注
	 */
	public String getBeizhu() {
		return beizhu;
	}

}

