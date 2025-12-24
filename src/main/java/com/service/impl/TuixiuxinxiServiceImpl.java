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


import com.dao.TuixiuxinxiDao;
import com.entity.TuixiuxinxiEntity;
import com.service.TuixiuxinxiService;
import com.entity.vo.TuixiuxinxiVO;
import com.entity.view.TuixiuxinxiView;

@Service("tuixiuxinxiService")
public class TuixiuxinxiServiceImpl extends ServiceImpl<TuixiuxinxiDao, TuixiuxinxiEntity> implements TuixiuxinxiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<TuixiuxinxiEntity> page = this.selectPage(
                new Query<TuixiuxinxiEntity>(params).getPage(),
                new EntityWrapper<TuixiuxinxiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<TuixiuxinxiEntity> wrapper) {
		  Page<TuixiuxinxiView> page =new Query<TuixiuxinxiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<TuixiuxinxiVO> selectListVO(Wrapper<TuixiuxinxiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public TuixiuxinxiVO selectVO(Wrapper<TuixiuxinxiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<TuixiuxinxiView> selectListView(Wrapper<TuixiuxinxiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public TuixiuxinxiView selectView(Wrapper<TuixiuxinxiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}

}


