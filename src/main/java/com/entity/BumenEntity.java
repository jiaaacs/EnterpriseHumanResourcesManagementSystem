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
 * 部门
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("bumen")
public class BumenEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public BumenEntity() {
		
	}
	
	public BumenEntity(T t) {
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
	 * 部门名称
	 */
					
	private String bumen;
	
	/**
	 * 人数
	 */
					
	private String renshu;
	
	/**
	 * 主管
	 */
					
	private String zhuguan;
	
	/**
	 * 经理
	 */
					
	private String jingli;
	
	/**
	 * 部门电话
	 */
					
	private String bumendianhua;
	
	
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
	 * 设置：部门名称
	 */
	public void setBumen(String bumen) {
		this.bumen = bumen;
	}
	/**
	 * 获取：部门名称
	 */
	public String getBumen() {
		return bumen;
	}
	/**
	 * 设置：人数
	 */
	public void setRenshu(String renshu) {
		this.renshu = renshu;
	}
	/**
	 * 获取：人数
	 */
	public String getRenshu() {
		return renshu;
	}
	/**
	 * 设置：主管
	 */
	public void setZhuguan(String zhuguan) {
		this.zhuguan = zhuguan;
	}
	/**
	 * 获取：主管
	 */
	public String getZhuguan() {
		return zhuguan;
	}
	/**
	 * 设置：经理
	 */
	public void setJingli(String jingli) {
		this.jingli = jingli;
	}
	/**
	 * 获取：经理
	 */
	public String getJingli() {
		return jingli;
	}
	/**
	 * 设置：部门电话
	 */
	public void setBumendianhua(String bumendianhua) {
		this.bumendianhua = bumendianhua;
	}
	/**
	 * 获取：部门电话
	 */
	public String getBumendianhua() {
		return bumendianhua;
	}

}
