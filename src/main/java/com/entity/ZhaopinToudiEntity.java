package com.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import com.baomidou.mybatisplus.enums.IdType;
import lombok.Data;

import java.util.Date;

/**
 * 招聘投递
 */
@Data
@TableName("zhaopin_toudi")
public class ZhaopinToudiEntity {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long zhaopinId;      // 对应招聘信息ID
    private String zhiwei;       // 应聘职位
    private String bumen;        // 应聘部门

    private String xingming;     // 姓名
    private String xingbie;      // 性别
    private String lianxidianhua;// 联系电话
    private String email;        // 邮箱

    private String xueli;        // 学历
    private String zhuanye;      // 专业
    private String gongzuojingli;// 工作经历

    private String jianli;       // 简历文件路径
    private String status;       // 已投递/面试中/已通过/未通过/已入职
    private String remark;       // 管理员备注

    private Date addtime;        // 投递时间
}

