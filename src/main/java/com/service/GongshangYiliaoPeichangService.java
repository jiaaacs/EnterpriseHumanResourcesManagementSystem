package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.GongshangYiliaoPeichangEntity;
import com.entity.view.GongshangYiliaoPeichangView;
import com.entity.vo.GongshangYiliaoPeichangVO;
import com.utils.PageUtils;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 工伤医疗与赔偿
 */
public interface GongshangYiliaoPeichangService extends IService<GongshangYiliaoPeichangEntity> {

    PageUtils queryPage(Map<String, Object> params);

    List<GongshangYiliaoPeichangVO> selectListVO(Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    GongshangYiliaoPeichangVO selectVO(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    List<GongshangYiliaoPeichangView> selectListView(Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    GongshangYiliaoPeichangView selectView(@Param("ew") Wrapper<GongshangYiliaoPeichangEntity> wrapper);

    PageUtils queryPage(Map<String, Object> params, Wrapper<GongshangYiliaoPeichangEntity> wrapper);
}
























