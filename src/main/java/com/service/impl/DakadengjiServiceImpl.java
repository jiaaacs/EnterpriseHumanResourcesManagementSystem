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


import com.dao.DakadengjiDao;
import com.entity.DakadengjiEntity;
import com.service.DakadengjiService;
import com.entity.vo.DakadengjiVO;
import com.entity.view.DakadengjiView;

@Service("dakadengjiService")
public class DakadengjiServiceImpl extends ServiceImpl<DakadengjiDao, DakadengjiEntity> implements DakadengjiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DakadengjiEntity> page = this.selectPage(
                new Query<DakadengjiEntity>(params).getPage(),
                new EntityWrapper<DakadengjiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DakadengjiEntity> wrapper) {
		  Page<DakadengjiView> page =new Query<DakadengjiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DakadengjiVO> selectListVO(Wrapper<DakadengjiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DakadengjiVO selectVO(Wrapper<DakadengjiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DakadengjiView> selectListView(Wrapper<DakadengjiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DakadengjiView selectView(Wrapper<DakadengjiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
