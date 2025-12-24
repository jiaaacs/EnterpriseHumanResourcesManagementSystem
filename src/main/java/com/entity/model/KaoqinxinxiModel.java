package com.entity.model;

import com.entity.KaoqinxinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

import com.fasterxml.jackson.annotation.JsonFormat;
import java.io.Serializable;
 

/**
 * 考勤信息
 * 接收传参的实体类  
 *（实际开发中配合移动端接口开发手动去掉些没用的字段， 后端一般用entity就够用了） 
 * 取自ModelAndView 的model名称
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
public class KaoqinxinxiModel  implements Serializable {
	private static final long serialVersionUID = 1L;

	 			
	/**
	 * 部门
	 */
	
	private String bumen;
		
	/**
	 * 出勤时间
	 */
	
	private String chuqinshijian;
		
	/**
	 * 请假天数
	 */
	
	private String qingjiatianshu;
		
	/**
	 * 平时加班
	 */
	
	private String pingshijiaban;
		
	/**
	 * 周末加班
	 */
	
	private String zhoumojiaban;
		
	/**
	 * 节假日加班
	 */
	
	private String jiejiarijiaban;
		
	/**
	 * 迟到次数
	 */
	
	private String chidaocishu;
		
	/**
	 * 早退次数
	 */
	
	private String zaotuicishu;
		
	/**
	 * 缺勤天数
	 */
	
	private String queqintianshu;
		
	/**
	 * 出差天数
	 */
	
	private String chuchatianshu;
		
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
	 * 设置：出勤时间
	 */
	 
	public void setChuqinshijian(String chuqinshijian) {
		this.chuqinshijian = chuqinshijian;
	}
	
	/**
	 * 获取：出勤时间
	 */
	public String getChuqinshijian() {
		return chuqinshijian;
	}
				
	
	/**
	 * 设置：请假天数
	 */
	 
	public void setQingjiatianshu(String qingjiatianshu) {
		this.qingjiatianshu = qingjiatianshu;
	}
	
	/**
	 * 获取：请假天数
	 */
	public String getQingjiatianshu() {
		return qingjiatianshu;
	}
				
	
	/**
	 * 设置：平时加班
	 */
	 
	public void setPingshijiaban(String pingshijiaban) {
		this.pingshijiaban = pingshijiaban;
	}
	
	/**
	 * 获取：平时加班
	 */
	public String getPingshijiaban() {
		return pingshijiaban;
	}
				
	
	/**
	 * 设置：周末加班
	 */
	 
	public void setZhoumojiaban(String zhoumojiaban) {
		this.zhoumojiaban = zhoumojiaban;
	}
	
	/**
	 * 获取：周末加班
	 */
	public String getZhoumojiaban() {
		return zhoumojiaban;
	}
				
	
	/**
	 * 设置：节假日加班
	 */
	 
	public void setJiejiarijiaban(String jiejiarijiaban) {
		this.jiejiarijiaban = jiejiarijiaban;
	}
	
	/**
	 * 获取：节假日加班
	 */
	public String getJiejiarijiaban() {
		return jiejiarijiaban;
	}
				
	
	/**
	 * 设置：迟到次数
	 */
	 
	public void setChidaocishu(String chidaocishu) {
		this.chidaocishu = chidaocishu;
	}
	
	/**
	 * 获取：迟到次数
	 */
	public String getChidaocishu() {
		return chidaocishu;
	}
				
	
	/**
	 * 设置：早退次数
	 */
	 
	public void setZaotuicishu(String zaotuicishu) {
		this.zaotuicishu = zaotuicishu;
	}
	
	/**
	 * 获取：早退次数
	 */
	public String getZaotuicishu() {
		return zaotuicishu;
	}
				
	
	/**
	 * 设置：缺勤天数
	 */
	 
	public void setQueqintianshu(String queqintianshu) {
		this.queqintianshu = queqintianshu;
	}
	
	/**
	 * 获取：缺勤天数
	 */
	public String getQueqintianshu() {
		return queqintianshu;
	}
				
	
	/**
	 * 设置：出差天数
	 */
	 
	public void setChuchatianshu(String chuchatianshu) {
		this.chuchatianshu = chuchatianshu;
	}
	
	/**
	 * 获取：出差天数
	 */
	public String getChuchatianshu() {
		return chuchatianshu;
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
