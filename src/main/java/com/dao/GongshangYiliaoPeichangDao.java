package com.dao;

import com.baomidou.mybatisplus.mapper.BaseMapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;
import com.entity.GongshangYiliaoPeichangEntity;
import com.entity.view.GongshangYiliaoPeichangView;
import com.entity.vo.GongshangYiliaoPeichangVO;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 工伤医疗与赔偿
 */
public interface GongshangYiliaoPeichangDao extends BaseMapper<GongshangYiliaoPeichangEntity> {

    List<GongshangYiliaoPeichangVO> selectListVO(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    GongshangYiliaoPeichangVO selectVO(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    List<GongshangYiliaoPeichangView> selectListView(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    List<GongshangYiliaoPeichangView> selectListView(Pagination page, @Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    GongshangYiliaoPeichangView selectView(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);
}
























