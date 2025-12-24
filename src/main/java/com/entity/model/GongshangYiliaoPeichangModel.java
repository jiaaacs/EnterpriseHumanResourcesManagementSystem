package com.entity.model;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

/**
 * 工伤医疗与赔偿
 * 接收传参的实体类
 */
public class GongshangYiliaoPeichangModel implements Serializable {
    private static final long serialVersionUID = 1L;

    private Long id;
    private Long gongshangId;
    private String yiliaoJigou;
    private BigDecimal yiliaoFeiyong;
    private String yiliaoMingxi;
    private BigDecimal peichangJine;
    private String peichangFangshi;
    private String peichangShuoming;
    private String peichangZhuangtai;
    private String banliRen;
    private String remark;
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date createTime;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Long getGongshangId() {
        return gongshangId;
    }

    public void setGongshangId(Long gongshangId) {
        this.gongshangId = gongshangId;
    }

    public String getYiliaoJigou() {
        return yiliaoJigou;
    }

    public void setYiliaoJigou(String yiliaoJigou) {
        this.yiliaoJigou = yiliaoJigou;
    }

    public BigDecimal getYiliaoFeiyong() {
        return yiliaoFeiyong;
    }

    public void setYiliaoFeiyong(BigDecimal yiliaoFeiyong) {
        this.yiliaoFeiyong = yiliaoFeiyong;
    }

    public String getYiliaoMingxi() {
        return yiliaoMingxi;
    }

    public void setYiliaoMingxi(String yiliaoMingxi) {
        this.yiliaoMingxi = yiliaoMingxi;
    }

    public BigDecimal getPeichangJine() {
        return peichangJine;
    }

    public void setPeichangJine(BigDecimal peichangJine) {
        this.peichangJine = peichangJine;
    }

    public String getPeichangFangshi() {
        return peichangFangshi;
    }

    public void setPeichangFangshi(String peichangFangshi) {
        this.peichangFangshi = peichangFangshi;
    }

    public String getPeichangShuoming() {
        return peichangShuoming;
    }

    public void setPeichangShuoming(String peichangShuoming) {
        this.peichangShuoming = peichangShuoming;
    }

    public String getPeichangZhuangtai() {
        return peichangZhuangtai;
    }

    public void setPeichangZhuangtai(String peichangZhuangtai) {
        this.peichangZhuangtai = peichangZhuangtai;
    }

    public String getBanliRen() {
        return banliRen;
    }

    public void setBanliRen(String banliRen) {
        this.banliRen = banliRen;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }
}
























