package com.service;

import com.baomidou.mybatisplus.service.IService;
import com.entity.PeixunjihuaEntity;

import java.util.List;

/**
 * 培训计划 服务
 */
public interface PeixunjihuaService extends IService<PeixunjihuaEntity> {

    /**
     * 查询所有培训计划（按时间倒序）
     */
    List<PeixunjihuaEntity> getAll();
}





























