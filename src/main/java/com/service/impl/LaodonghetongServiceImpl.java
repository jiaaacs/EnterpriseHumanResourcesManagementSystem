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


import com.dao.LaodonghetongDao;
import com.entity.LaodonghetongEntity;
import com.service.LaodonghetongService;

@Service("laodonghetongService")
public class LaodonghetongServiceImpl extends ServiceImpl<LaodonghetongDao, LaodonghetongEntity> implements LaodonghetongService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LaodonghetongEntity> page = this.selectPage(
                new Query<LaodonghetongEntity>(params).getPage(),
                new EntityWrapper<LaodonghetongEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LaodonghetongEntity> wrapper) {
		Page<LaodonghetongEntity> page = new Query<LaodonghetongEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LaodonghetongEntity> selectList(Wrapper<LaodonghetongEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}


