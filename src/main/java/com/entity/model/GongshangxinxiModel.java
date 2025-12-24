package com.entity.model;

import java.io.Serializable;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

/**
 * 工伤信息
 * 接收传参的实体类
 */
public class GongshangxinxiModel implements Serializable {
    private static final long serialVersionUID = 1L;

    private Long id;
    private Long yuangongId;
    private String xingming;
    private String bumen;
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date shiguShijian;
    private String shiguDidian;
    private String shiguYuanyin;
    private String shangqingMiaoshu;
    private String shenbaoRen;
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date shenbaoShijian;
    private String status;
    private String remark;
    private Double yiliaoFeiyong;
    private Double peichangJine;
    private String zhengming;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getYuangongId() {
        return yuangongId;
    }

    public void setYuangongId(Long yuangongId) {
        this.yuangongId = yuangongId;
    }

    public String getXingming() {
        return xingming;
    }

    public void setXingming(String xingming) {
        this.xingming = xingming;
    }

    public String getBumen() {
        return bumen;
    }

    public void setBumen(String bumen) {
        this.bumen = bumen;
    }

    public Date getShiguShijian() {
        return shiguShijian;
    }

    public void setShiguShijian(Date shiguShijian) {
        this.shiguShijian = shiguShijian;
    }

    public String getShiguDidian() {
        return shiguDidian;
    }

    public void setShiguDidian(String shiguDidian) {
        this.shiguDidian = shiguDidian;
    }

    public String getShiguYuanyin() {
        return shiguYuanyin;
    }

    public void setShiguYuanyin(String shiguYuanyin) {
        this.shiguYuanyin = shiguYuanyin;
    }

    public String getShangqingMiaoshu() {
        return shangqingMiaoshu;
    }

    public void setShangqingMiaoshu(String shangqingMiaoshu) {
        this.shangqingMiaoshu = shangqingMiaoshu;
    }

    public String getShenbaoRen() {
        return shenbaoRen;
    }

    public void setShenbaoRen(String shenbaoRen) {
        this.shenbaoRen = shenbaoRen;
    }

    public Date getShenbaoShijian() {
        return shenbaoShijian;
    }

    public void setShenbaoShijian(Date shenbaoShijian) {
        this.shenbaoShijian = shenbaoShijian;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public Double getYiliaoFeiyong() {
        return yiliaoFeiyong;
    }

    public void setYiliaoFeiyong(Double yiliaoFeiyong) {
        this.yiliaoFeiyong = yiliaoFeiyong;
    }

    public Double getPeichangJine() {
        return peichangJine;
    }

    public void setPeichangJine(Double peichangJine) {
        this.peichangJine = peichangJine;
    }

    public String getZhengming() {
        return zhengming;
    }

    public void setZhengming(String zhengming) {
        this.zhengming = zhengming;
    }
}

