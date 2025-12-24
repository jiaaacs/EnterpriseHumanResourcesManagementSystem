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
 * 员工考核
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("yuangongkaohe")
public class YuangongkaoheEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public YuangongkaoheEntity() {
		
	}
	
	public YuangongkaoheEntity(T t) {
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
	 * 员工工号
	 */
					
	private String yuangonggonghao;
	
	/**
	 * 员工姓名
	 */
					
	private String yuangongxingming;
	
	/**
	 * 部门
	 */
					
	private String bumen;
	
	/**
	 * 职位
	 */
					
	private String zhiwei;
	
	/**
	 * 考核日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date kaoheriqi;
	
	/**
	 * 考核内容
	 */
					
	private String kaoheneirong;
	
	/**
	 * 绩效
	 */
					
	private String jixiao;
	
	/**
	 * 考核率(%)
	 */
	private Double kaohelv;
	
	/**
	 * 考核人
	 */
	private String kaoheren;
	
	/**
	 * 考核结果(优秀/良好/及格/不及格)
	 */
	private String kaohejieguo;
	
	/**
	 * 改进建议
	 */
	private String improve;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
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
	public void setYuangongxingming(String yuangongxingming) {
		this.yuangongxingming = yuangongxingming;
	}
	/**
	 * 获取：员工姓名
	 */
	public String getYuangongxingming() {
		return yuangongxingming;
	}
	/**
	 * 设置：部门
	 */
	public void setBumen(String bumen) {
		this.bumen = bumen;
	}
	/**
	 * 获取：部门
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
	 * 设置：考核日期
	 */
	public void setKaoheriqi(Date kaoheriqi) {
		this.kaoheriqi = kaoheriqi;
	}
	/**
	 * 获取：考核日期
	 */
	public Date getKaoheriqi() {
		return kaoheriqi;
	}
	/**
	 * 设置：考核内容
	 */
	public void setKaoheneirong(String kaoheneirong) {
		this.kaoheneirong = kaoheneirong;
	}
	/**
	 * 获取：考核内容
	 */
	public String getKaoheneirong() {
		return kaoheneirong;
	}
	/**
	 * 设置：绩效
	 */
	public void setJixiao(String jixiao) {
		this.jixiao = jixiao;
	}
	/**
	 * 获取：绩效
	 */
	public String getJixiao() {
		return jixiao;
	}
	
	/**
	 * 设置：考核率(%)
	 */
	public void setKaohelv(Double kaohelv) {
		this.kaohelv = kaohelv;
	}
	/**
	 * 获取：考核率(%)
	 */
	public Double getKaohelv() {
		return kaohelv;
	}
	/**
	 * 设置：考核人
	 */
	public void setKaoheren(String kaoheren) {
		this.kaoheren = kaoheren;
	}
	/**
	 * 获取：考核人
	 */
	public String getKaoheren() {
		return kaoheren;
	}
	/**
	 * 设置：考核结果(优秀/良好/及格/不及格)
	 */
	public void setKaohejieguo(String kaohejieguo) {
		this.kaohejieguo = kaohejieguo;
	}
	/**
	 * 获取：考核结果(优秀/良好/及格/不及格)
	 */
	public String getKaohejieguo() {
		return kaohejieguo;
	}
	/**
	 * 设置：改进建议
	 */
	public void setImprove(String improve) {
		this.improve = improve;
	}
	/**
	 * 获取：改进建议
	 */
	public String getImprove() {
		return improve;
	}

}
