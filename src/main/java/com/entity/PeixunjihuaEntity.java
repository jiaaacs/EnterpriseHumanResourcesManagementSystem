package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.enums.IdType;
import lombok.Data;

import java.util.Date;

/**
 * 培训计划表
 */
@Data
@TableName("peixunjihua")
public class PeixunjihuaEntity {

    @TableId(type = IdType.AUTO)
    private Long id;                 // 计划ID（主键）

    private String peixunName;       // 培训名称

    private String peixunType;       // 培训类型

    private String peixunObject;     // 培训对象

    // 为了简化前后端时间格式处理，这里使用字符串存储时间，例如 "2025-01-10 18:00:00"
    private String peixunTime;       // 培训开始时间

    private String peixunDuration;   // 培训时长

    private String peixunDidian;     // 培训地点

    private String peixunTeacher;    // 培训讲师

    private String peixunContent;    // 培训内容大纲

    private Integer peixunNum;       // 计划培训人数

    private Integer actualNum;       // 实际培训人数

    private String peixunStatus;     // 培训状态（未开始 / 进行中 / 已完成）

    private Date createTime;         // 创建时间

    private Date updateTime;         // 更新时间
}


