package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 离职薪资与社保结算
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-12-19 16:30:00
 */
@TableName("lizhi_jiesuan")
public class LizhiJiesuanEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public LizhiJiesuanEntity() {
		
	}
	
	public LizhiJiesuanEntity(T t) {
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
	 * 离职申请ID
	 */
					
	private Long lizhiId;
	
	/**
	 * 最后一次应发工资
	 */
					
	private BigDecimal lastSalary;
	
	/**
	 * 补贴金额
	 */
					
	private BigDecimal butieJine;
	
	/**
	 * 扣款金额
	 */
					
	private BigDecimal koukuanJine;
	
	/**
	 * 最终结算工资
	 */
					
	private BigDecimal finalSalary;
	
	/**
	 * 社保清算状态
	 */
					
	private String shebaoClearStatus;
	
	/**
	 * 公积金清算状态
	 */
					
	private String gongjijinClearStatus;
	
	/**
	 * 结算完成日期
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
	 * 设置：离职申请ID
	 */
	public void setLizhiId(Long lizhiId) {
		this.lizhiId = lizhiId;
	}
	/**
	 * 获取：离职申请ID
	 */
	public Long getLizhiId() {
		return lizhiId;
	}
	/**
	 * 设置：最后一次应发工资
	 */
	public void setLastSalary(BigDecimal lastSalary) {
		this.lastSalary = lastSalary;
	}
	/**
	 * 获取：最后一次应发工资
	 */
	public BigDecimal getLastSalary() {
		return lastSalary;
	}
	/**
	 * 设置：补贴金额
	 */
	public void setButieJine(BigDecimal butieJine) {
		this.butieJine = butieJine;
	}
	/**
	 * 获取：补贴金额
	 */
	public BigDecimal getButieJine() {
		return butieJine;
	}
	/**
	 * 设置：扣款金额
	 */
	public void setKoukuanJine(BigDecimal koukuanJine) {
		this.koukuanJine = koukuanJine;
	}
	/**
	 * 获取：扣款金额
	 */
	public BigDecimal getKoukuanJine() {
		return koukuanJine;
	}
	/**
	 * 设置：最终结算工资
	 */
	public void setFinalSalary(BigDecimal finalSalary) {
		this.finalSalary = finalSalary;
	}
	/**
	 * 获取：最终结算工资
	 */
	public BigDecimal getFinalSalary() {
		return finalSalary;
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
	 * 设置：结算完成日期
	 */
	public void setClearDate(Date clearDate) {
		this.clearDate = clearDate;
	}
	/**
	 * 获取：结算完成日期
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


