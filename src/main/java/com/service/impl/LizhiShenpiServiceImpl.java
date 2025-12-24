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


import com.dao.LizhiShenpiDao;
import com.entity.LizhiShenpiEntity;
import com.service.LizhiShenpiService;

@Service("lizhiShenpiService")
public class LizhiShenpiServiceImpl extends ServiceImpl<LizhiShenpiDao, LizhiShenpiEntity> implements LizhiShenpiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LizhiShenpiEntity> page = this.selectPage(
                new Query<LizhiShenpiEntity>(params).getPage(),
                new EntityWrapper<LizhiShenpiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LizhiShenpiEntity> wrapper) {
		Page<LizhiShenpiEntity> page = new Query<LizhiShenpiEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LizhiShenpiEntity> selectList(Wrapper<LizhiShenpiEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

