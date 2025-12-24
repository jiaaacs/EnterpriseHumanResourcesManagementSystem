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


import com.dao.TuixiuDaiyuDao;
import com.entity.TuixiuDaiyuEntity;
import com.service.TuixiuDaiyuService;

@Service("tuixiuDaiyuService")
public class TuixiuDaiyuServiceImpl extends ServiceImpl<TuixiuDaiyuDao, TuixiuDaiyuEntity> implements TuixiuDaiyuService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TuixiuDaiyuEntity> page = this.selectPage(
                new Query<TuixiuDaiyuEntity>(params).getPage(),
                new EntityWrapper<TuixiuDaiyuEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TuixiuDaiyuEntity> wrapper) {
		Page<TuixiuDaiyuEntity> page = new Query<TuixiuDaiyuEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<TuixiuDaiyuEntity> selectList(Wrapper<TuixiuDaiyuEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

