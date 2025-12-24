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


import com.dao.LizhifengxianDao;
import com.entity.LizhifengxianEntity;
import com.service.LizhifengxianService;

@Service("lizhifengxianService")
public class LizhifengxianServiceImpl extends ServiceImpl<LizhifengxianDao, LizhifengxianEntity> implements LizhifengxianService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<LizhifengxianEntity> page = this.selectPage(
                new Query<LizhifengxianEntity>(params).getPage(),
                new EntityWrapper<LizhifengxianEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<LizhifengxianEntity> wrapper) {
		  Page<LizhifengxianEntity> page =new Query<LizhifengxianEntity>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<LizhifengxianEntity> selectListView(Wrapper<LizhifengxianEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}


}

