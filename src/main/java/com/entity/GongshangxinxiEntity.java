package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.enums.IdType;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;
import org.apache.commons.beanutils.BeanUtils;

import java.io.Serializable;
import java.lang.reflect.InvocationTargetException;
import java.util.Date;

/**
 * 工伤信息
 * 数据库通用操作实体类（普通增删改查）
 */
@TableName("gongshangxinxi")
public class GongshangxinxiEntity<T> implements Serializable {
    private static final long serialVersionUID = 1L;

    public GongshangxinxiEntity() {
    }

    public GongshangxinxiEntity(T t) {
        try {
            BeanUtils.copyProperties(this, t);
        } catch (IllegalAccessException | InvocationTargetException e) {
            e.printStackTrace();
        }
    }

    /**
     * 主键id
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 创建时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    @TableField(value = "create_time", fill = FieldFill.INSERT)
    private Date createTime;

    /**
     * 员工ID（关联yuangong表）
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
     * 事故发生时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date shiguShijian;

    /**
     * 事故地点
     */
    private String shiguDidian;

    /**
     * 事故原因
     */
    private String shiguYuanyin;

    /**
     * 伤情描述
     */
    private String shangqingMiaoshu;

    /**
     * 申报人
     */
    private String shenbaoRen;

    /**
     * 申报时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date shenbaoShijian;

    /**
     * 审核状态（待审核/已通过/未通过）
     */
    private String status;

    /**
     * 审核备注
     */
    private String remark;

    /**
     * 医疗费用
     */
    private Double yiliaoFeiyong;

    /**
     * 赔偿金额
     */
    private Double peichangJine;

    /**
     * 三甲医院诊断证明（文件路径）
     */
    private String zhengming;


    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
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

