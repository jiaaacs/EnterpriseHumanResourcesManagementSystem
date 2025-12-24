package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.enums.IdType;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;

/**
 * 员工画像
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @date 2024-12-20
 */
@TableName("employee_profile")
public class EmployeeProfileEntity implements Serializable {
    private static final long serialVersionUID = 1L;

    public EmployeeProfileEntity() {
    }

    /**
     * 主键id
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 员工ID（关联yuangong表）
     */
    private Long yuangongId;

    /**
     * 群体标签（如高潜力/技术骨干/稳定型）
     */
    private String groupTag;

    /**
     * 细分标签（JSON格式，如"高绩效,培训积极,全勤标兵"）
     */
    private String detailTags;

    /**
     * 标签权重（JSON格式，如"0.9,0.8,0.7"）
     */
    private String tagWeights;

    /**
     * 能力得分（JSON格式，如{"技术能力":85,"沟通能力":80,"团队协作":90}）
     */
    private String competencyScores;

    /**
     * 更新周期
     */
    private String updateCycle;

    /**
     * 最后更新时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date lastUpdateTime;

    /**
     * 创建时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date createTime;

    /**
     * 更新时间
     */
    @JsonFormat(locale = "zh", timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat
    private Date updateTime;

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

    public String getGroupTag() {
        return groupTag;
    }

    public void setGroupTag(String groupTag) {
        this.groupTag = groupTag;
    }

    public String getDetailTags() {
        return detailTags;
    }

    public void setDetailTags(String detailTags) {
        this.detailTags = detailTags;
    }

    public String getTagWeights() {
        return tagWeights;
    }

    public void setTagWeights(String tagWeights) {
        this.tagWeights = tagWeights;
    }

    public String getCompetencyScores() {
        return competencyScores;
    }

    public void setCompetencyScores(String competencyScores) {
        this.competencyScores = competencyScores;
    }

    public String getUpdateCycle() {
        return updateCycle;
    }

    public void setUpdateCycle(String updateCycle) {
        this.updateCycle = updateCycle;
    }

    public Date getLastUpdateTime() {
        return lastUpdateTime;
    }

    public void setLastUpdateTime(Date lastUpdateTime) {
        this.lastUpdateTime = lastUpdateTime;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }
}



