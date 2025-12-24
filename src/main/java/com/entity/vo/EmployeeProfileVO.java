package com.entity.vo;

import com.entity.EmployeeProfileEntity;
import com.baomidou.mybatisplus.annotations.TableField;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;

/**
 * 员工画像
 * 手机端接口返回实体辅助类 
 * （主要作用去除一些不必要的字段）
 * @author 
 * @email 
 * @date 2024-12-20
 */
public class EmployeeProfileVO implements Serializable {
	private static final long serialVersionUID = 1L;

	/**
	 * 主键id
	 */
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
	 * 细分标签（JSON格式）
	 */
	private String detailTags;
	
	/**
	 * 标签权重（JSON格式）
	 */
	private String tagWeights;
	
	/**
	 * 能力得分（JSON格式）
	 */
	private String competencyScores;
	
	/**
	 * 更新周期
	 */
	private String updateCycle;
	
	/**
	 * 最后更新时间
	 */
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date lastUpdateTime;
	
	// getters and setters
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
}



