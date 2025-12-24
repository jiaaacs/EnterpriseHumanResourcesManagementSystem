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
 * 工资信息
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("gongzixinxi")
public class GongzixinxiEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public GongzixinxiEntity() {
		
	}
	
	public GongzixinxiEntity(T t) {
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
	 * 基本工资
	 */
					
	private Double jibengongzi;
	
	/**
	 * 餐补
	 */
					
	private Double canbu;
	
	/**
	 * 交通补贴
	 */
					
	private Double jiaotongbutie;
	
	/**
	 * 五险一金
	 */
					
	private Double wuxianyijin;
	
	/**
	 * 迟到
	 */
					
	private Double chidao;
	
	/**
	 * 早退
	 */
					
	private Double zaotui;
	
	/**
	 * 病假
	 */
					
	private Double bingjia;
	
	/**
	 * 全勤奖金
	 */
					
	private Double quanqinjiangjin;
	
	/**
	 * 个人所得税
	 */
					
	private Double gerensuodeshui;
	
	/**
	 * 实发工资
	 */
					
	private Double shifagongzi;
	
	/**
	 * 登记时间
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat 		
	private Date dengjishijian;
	
	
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

	public String getYuangongxingming() {
		return yuangongxingming;
	}

	public void setYuangongxingming(String yuangongxingming) {
		this.yuangongxingming = yuangongxingming;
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
	 * 设置：基本工资
	 */
	public void setJibengongzi(Double jibengongzi) {
		this.jibengongzi = jibengongzi;
	}
	/**
	 * 获取：基本工资
	 */
	public Double getJibengongzi() {
		return jibengongzi;
	}
	/**
	 * 设置：餐补
	 */
	public void setCanbu(Double canbu) {
		this.canbu = canbu;
	}
	/**
	 * 获取：餐补
	 */
	public Double getCanbu() {
		return canbu;
	}
	/**
	 * 设置：交通补贴
	 */
	public void setJiaotongbutie(Double jiaotongbutie) {
		this.jiaotongbutie = jiaotongbutie;
	}
	/**
	 * 获取：交通补贴
	 */
	public Double getJiaotongbutie() {
		return jiaotongbutie;
	}
	/**
	 * 设置：五险一金
	 */
	public void setWuxianyijin(Double wuxianyijin) {
		this.wuxianyijin = wuxianyijin;
	}
	/**
	 * 获取：五险一金
	 */
	public Double getWuxianyijin() {
		return wuxianyijin;
	}
	/**
	 * 设置：迟到
	 */
	public void setChidao(Double chidao) {
		this.chidao = chidao;
	}
	/**
	 * 获取：迟到
	 */
	public Double getChidao() {
		return chidao;
	}
	/**
	 * 设置：早退
	 */
	public void setZaotui(Double zaotui) {
		this.zaotui = zaotui;
	}
	/**
	 * 获取：早退
	 */
	public Double getZaotui() {
		return zaotui;
	}
	/**
	 * 设置：病假
	 */
	public void setBingjia(Double bingjia) {
		this.bingjia = bingjia;
	}
	/**
	 * 获取：病假
	 */
	public Double getBingjia() {
		return bingjia;
	}
	/**
	 * 设置：全勤奖金
	 */
	public void setQuanqinjiangjin(Double quanqinjiangjin) {
		this.quanqinjiangjin = quanqinjiangjin;
	}
	/**
	 * 获取：全勤奖金
	 */
	public Double getQuanqinjiangjin() {
		return quanqinjiangjin;
	}
	/**
	 * 设置：个人所得税
	 */
	public void setGerensuodeshui(Double gerensuodeshui) {
		this.gerensuodeshui = gerensuodeshui;
	}
	/**
	 * 获取：个人所得税
	 */
	public Double getGerensuodeshui() {
		return gerensuodeshui;
	}
	/**
	 * 设置：实发工资
	 */
	public void setShifagongzi(Double shifagongzi) {
		this.shifagongzi = shifagongzi;
	}
	/**
	 * 获取：实发工资
	 */
	public Double getShifagongzi() {
		return shifagongzi;
	}
	/**
	 * 设置：登记时间
	 */
	public void setDengjishijian(Date dengjishijian) {
		this.dengjishijian = dengjishijian;
	}
	/**
	 * 获取：登记时间
	 */
	public Date getDengjishijian() {
		return dengjishijian;
	}

}
