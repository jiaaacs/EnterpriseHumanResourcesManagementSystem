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


import com.dao.TuixiuYujingDao;
import com.entity.TuixiuYujingEntity;
import com.service.TuixiuYujingService;

@Service("tuixiuYujingService")
public class TuixiuYujingServiceImpl extends ServiceImpl<TuixiuYujingDao, TuixiuYujingEntity> implements TuixiuYujingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TuixiuYujingEntity> page = this.selectPage(
                new Query<TuixiuYujingEntity>(params).getPage(),
                new EntityWrapper<TuixiuYujingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TuixiuYujingEntity> wrapper) {
		Page<TuixiuYujingEntity> page = new Query<TuixiuYujingEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<TuixiuYujingEntity> selectList(Wrapper<TuixiuYujingEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

