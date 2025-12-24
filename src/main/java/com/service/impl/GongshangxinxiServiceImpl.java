package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.GongshangxinxiDao;
import com.entity.GongshangxinxiEntity;
import com.entity.view.GongshangxinxiView;
import com.entity.vo.GongshangxinxiVO;
import com.service.GongshangxinxiService;
import com.utils.PageUtils;
import com.utils.Query;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service("gongshangxinxiService")
public class GongshangxinxiServiceImpl extends ServiceImpl<GongshangxinxiDao, GongshangxinxiEntity> implements GongshangxinxiService {

    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<GongshangxinxiEntity> page = this.selectPage(
                new Query<GongshangxinxiEntity>(params).getPage(),
                new EntityWrapper<GongshangxinxiEntity>()
        );
        return new PageUtils(page);
    }

    @Override
    public PageUtils queryPage(Map<String, Object> params, Wrapper<GongshangxinxiEntity> wrapper) {
        Page<GongshangxinxiView> page = new Query<GongshangxinxiView>(params).getPage();
        page.setRecords(baseMapper.selectListView(page, wrapper));
        return new PageUtils(page);
    }

    @Override
    public List<GongshangxinxiVO> selectListVO(Wrapper<GongshangxinxiEntity> wrapper) {
        return baseMapper.selectListVO(wrapper);
    }

    @Override
    public GongshangxinxiVO selectVO(Wrapper<GongshangxinxiEntity> wrapper) {
        return baseMapper.selectVO(wrapper);
    }

    @Override
    public List<GongshangxinxiView> selectListView(Wrapper<GongshangxinxiEntity> wrapper) {
        return baseMapper.selectListView(wrapper);
    }

    @Override
    public GongshangxinxiView selectView(Wrapper<GongshangxinxiEntity> wrapper) {
        return baseMapper.selectView(wrapper);
    }
}
























