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


import com.dao.LizhiJiesuanDao;
import com.entity.LizhiJiesuanEntity;
import com.service.LizhiJiesuanService;

@Service("lizhiJiesuanService")
public class LizhiJiesuanServiceImpl extends ServiceImpl<LizhiJiesuanDao, LizhiJiesuanEntity> implements LizhiJiesuanService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LizhiJiesuanEntity> page = this.selectPage(
                new Query<LizhiJiesuanEntity>(params).getPage(),
                new EntityWrapper<LizhiJiesuanEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LizhiJiesuanEntity> wrapper) {
		Page<LizhiJiesuanEntity> page = new Query<LizhiJiesuanEntity>(params).getPage();
		page = this.selectPage(page, wrapper);
		return new PageUtils(page);
	}

    
    @Override
	public List<LizhiJiesuanEntity> selectList(Wrapper<LizhiJiesuanEntity> wrapper) {
		return baseMapper.selectList(wrapper);
	}

}

