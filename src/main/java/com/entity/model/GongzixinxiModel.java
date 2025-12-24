package com.entity.model;

import com.entity.GongzixinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 工资信息
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class GongzixinxiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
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
