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


import com.dao.LizhiShenqingDao;
import com.entity.LizhiShenqingEntity;
import com.service.LizhiShenqingService;

@Service("lizhiShenqingService")
public class LizhiShenqingServiceImpl extends ServiceImpl<LizhiShenqingDao, LizhiShenqingEntity> implements LizhiShenqingService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LizhiShenqingEntity> page = this.selectPage(
                new Query<LizhiShenqingEntity>(params).getPage(),
                new EntityWrapper<LizhiShenqingEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LizhiShenqingEntity> wrapper) {
		Page<LizhiShenqingEntity> page = new Query<LizhiShenqingEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LizhiShenqingEntity> selectList(Wrapper<LizhiShenqingEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

