package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.IdType;
import lombok.Data;

import java.util.Date;

/**
 * 招聘信息表
 */
@Data
@TableName("zhaopinxinxi")
public class ZhaopinxinxiEntity {

    @TableId(type = IdType.AUTO)
    private Long id;                // 招聘ID（主键）
    private Long zhiweiId;          // 岗位ID，关联 zhiwei 表
    @TableField("zhiwei_name")
    private String zhiweiMingcheng; // 职位名称（冗余存储）
    private String bumen;           // 招聘部门
    private Integer zhaopinNum;     // 招聘人数
    private Integer zhaopinStatus;  // 状态：1=招聘中，0=已截止
    private String gongzuoDidian;   // 工作地点
    private String zhiweiDesc;      // 岗位职责
    private String renzhiYaojian;   // 任职要求
    private String contactPerson;   // 联系人
    private String contactPhone;    // 联系电话
    private String contactEmail;    // 投递邮箱
    private Date startTime;         // 开始时间
    private Date endTime;           // 截止时间

    private Date createTime;
    private Date updateTime;

    /**
     * 关联的职位名称（非表字段）
     */
    @TableField(exist = false)
    private String zhiweiName;
}
