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


import com.dao.YuangongkaoheDao;
import com.entity.YuangongkaoheEntity;
import com.service.YuangongkaoheService;
import com.entity.vo.YuangongkaoheVO;
import com.entity.view.YuangongkaoheView;

@Service("yuangongkaoheService")
public class YuangongkaoheServiceImpl extends ServiceImpl<YuangongkaoheDao, YuangongkaoheEntity> implements YuangongkaoheService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<YuangongkaoheEntity> page = this.selectPage(
                new Query<YuangongkaoheEntity>(params).getPage(),
                new EntityWrapper<YuangongkaoheEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<YuangongkaoheEntity> wrapper) {
		  Page<YuangongkaoheView> page =new Query<YuangongkaoheView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<YuangongkaoheVO> selectListVO(Wrapper<YuangongkaoheEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public YuangongkaoheVO selectVO(Wrapper<YuangongkaoheEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<YuangongkaoheView> selectListView(Wrapper<YuangongkaoheEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public YuangongkaoheView selectView(Wrapper<YuangongkaoheEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
