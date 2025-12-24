package com.dao;

import com.entity.GongshangxinxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import com.entity.view.GongshangxinxiView;
import com.entity.vo.GongshangxinxiVO;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 工伤信息
 */
public interface GongshangxinxiDao extends BaseMapper<GongshangxinxiEntity> {

    List<GongshangxinxiVO> selectListVO(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    GongshangxinxiVO selectVO(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    List<GongshangxinxiView> selectListView(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    List<GongshangxinxiView> selectListView(Pagination page, @Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    GongshangxinxiView selectView(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);
}
























