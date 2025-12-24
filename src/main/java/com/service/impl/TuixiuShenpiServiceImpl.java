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


import com.dao.TuixiuShenpiDao;
import com.entity.TuixiuShenpiEntity;
import com.service.TuixiuShenpiService;

@Service("tuixiuShenpiService")
public class TuixiuShenpiServiceImpl extends ServiceImpl<TuixiuShenpiDao, TuixiuShenpiEntity> implements TuixiuShenpiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TuixiuShenpiEntity> page = this.selectPage(
                new Query<TuixiuShenpiEntity>(params).getPage(),
                new EntityWrapper<TuixiuShenpiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TuixiuShenpiEntity> wrapper) {
		Page<TuixiuShenpiEntity> page = new Query<TuixiuShenpiEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<TuixiuShenpiEntity> selectList(Wrapper<TuixiuShenpiEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

