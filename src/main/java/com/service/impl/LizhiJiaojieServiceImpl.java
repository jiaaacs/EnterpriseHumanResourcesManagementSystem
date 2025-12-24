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


import com.dao.LizhiJiaojieDao;
import com.entity.LizhiJiaojieEntity;
import com.service.LizhiJiaojieService;

@Service("lizhiJiaojieService")
public class LizhiJiaojieServiceImpl extends ServiceImpl<LizhiJiaojieDao, LizhiJiaojieEntity> implements LizhiJiaojieService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LizhiJiaojieEntity> page = this.selectPage(
                new Query<LizhiJiaojieEntity>(params).getPage(),
                new EntityWrapper<LizhiJiaojieEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LizhiJiaojieEntity> wrapper) {
		Page<LizhiJiaojieEntity> page = new Query<LizhiJiaojieEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LizhiJiaojieEntity> selectList(Wrapper<LizhiJiaojieEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

