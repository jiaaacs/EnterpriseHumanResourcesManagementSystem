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


import com.dao.GanyufanganDao;
import com.entity.GanyufanganEntity;
import com.service.GanyufanganService;

@Service("ganyufanganService")
public class GanyufanganServiceImpl extends ServiceImpl<GanyufanganDao, GanyufanganEntity> implements GanyufanganService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<GanyufanganEntity> page = this.selectPage(
                new Query<GanyufanganEntity>(params).getPage(),
                new EntityWrapper<GanyufanganEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<GanyufanganEntity> wrapper) {
		  Page<GanyufanganEntity> page =new Query<GanyufanganEntity>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
    @Override
	public List<GanyufanganEntity> selectListView(Wrapper<GanyufanganEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}


}

