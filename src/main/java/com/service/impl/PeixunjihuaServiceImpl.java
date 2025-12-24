package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.PeixunjihuaDao;
import com.entity.PeixunjihuaEntity;
import com.service.PeixunjihuaService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service("peixunjihuaService")
public class PeixunjihuaServiceImpl extends ServiceImpl<PeixunjihuaDao, PeixunjihuaEntity>
        implements PeixunjihuaService {

    @Override
    public List<PeixunjihuaEntity> getAll() {
        return baseMapper.selectList(new EntityWrapper<PeixunjihuaEntity>()
                .orderBy("peixun_time", false));
    }
}





























