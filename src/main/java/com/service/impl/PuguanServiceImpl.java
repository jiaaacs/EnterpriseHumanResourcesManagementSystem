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


import com.dao.PuguanDao;
import com.entity.PuguanEntity;
import com.service.PuguanService;
import com.entity.vo.PuguanVO;
import com.entity.view.PuguanView;

@Service("puguanService")
public class PuguanServiceImpl extends ServiceImpl<PuguanDao, PuguanEntity> implements PuguanService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<PuguanEntity> page = this.selectPage(
                new Query<PuguanEntity>(params).getPage(),
                new EntityWrapper<PuguanEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<PuguanEntity> wrapper) {
		  Page<PuguanView> page =new Query<PuguanView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<PuguanVO> selectListVO(Wrapper<PuguanEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public PuguanVO selectVO(Wrapper<PuguanEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<PuguanView> selectListView(Wrapper<PuguanEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public PuguanView selectView(Wrapper<PuguanEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
