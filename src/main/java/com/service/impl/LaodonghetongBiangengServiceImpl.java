package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.LaodonghetongBiangengDao;
import com.entity.LaodonghetongBiangengEntity;
import com.service.LaodonghetongBiangengService;

@Service("laodonghetongBiangengService")
public class LaodonghetongBiangengServiceImpl extends ServiceImpl<LaodonghetongBiangengDao, LaodonghetongBiangengEntity> implements LaodonghetongBiangengService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LaodonghetongBiangengEntity> page = this.selectPage(
                new Query<LaodonghetongBiangengEntity>(params).getPage(),
                new EntityWrapper<LaodonghetongBiangengEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LaodonghetongBiangengEntity> wrapper) {
		Page<LaodonghetongBiangengEntity> page = new Query<LaodonghetongBiangengEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LaodonghetongBiangengEntity> selectList(Wrapper<LaodonghetongBiangengEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}


