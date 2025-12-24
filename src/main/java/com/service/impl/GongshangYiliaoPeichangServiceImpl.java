package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.GongshangYiliaoPeichangDao;
import com.entity.GongshangYiliaoPeichangEntity;
import com.entity.view.GongshangYiliaoPeichangView;
import com.entity.vo.GongshangYiliaoPeichangVO;
import com.service.GongshangYiliaoPeichangService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service("gongshangYiliaoPeichangService")
public class GongshangYiliaoPeichangServiceImpl extends ServiceImpl<GongshangYiliaoPeichangDao, GongshangYiliaoPeichangEntity> implements GongshangYiliaoPeichangService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<GongshangYiliaoPeichangEntity> page = this.selectPage(
                new Query<GongshangYiliaoPeichangEntity>(params).getPage(),
                new EntityWrapper<GongshangYiliaoPeichangEntity>()
        );
        return new PageUtils(page);
    }

    @Override
    public PageUtils queryPage(Map<String, Object> params, Wrapper<GongshangYiliaoPeichangEntity> wrapper) {
        Page<GongshangYiliaoPeichangView> page = new Query<GongshangYiliaoPeichangView>(params).getPage();
        page.setRecords(baseMapper.selectListView(page, wrapper));
        return new PageUtils(page);
    }

    @Override
    public List<GongshangYiliaoPeichangVO> selectListVO(Wrapper<GongshangYiliaoPeichangEntity> wrapper) {
        return baseMapper.selectListVO(wrapper);
    }

    @Override
    public GongshangYiliaoPeichangVO selectVO(Wrapper<GongshangYiliaoPeichangEntity> wrapper) {
        return baseMapper.selectVO(wrapper);
    }

    @Override
    public List<GongshangYiliaoPeichangView> selectListView(Wrapper<GongshangYiliaoPeichangEntity> wrapper) {
        return baseMapper.selectListView(wrapper);
    }

    @Override
    public GongshangYiliaoPeichangView selectView(Wrapper<GongshangYiliaoPeichangEntity> wrapper) {
        return baseMapper.selectView(wrapper);
    }
}
























