package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.entity.GongshangxinxiEntity;
import com.entity.view.GongshangxinxiView;
import com.entity.vo.GongshangxinxiVO;
import com.utils.PageUtils;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 工伤信息
 */
public interface GongshangxinxiService extends IService<GongshangxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);

    List<GongshangxinxiVO> selectListVO(Wrapper<GongshangxinxiEntity> wrapper);

    GongshangxinxiVO selectVO(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    List<GongshangxinxiView> selectListView(Wrapper<GongshangxinxiEntity> wrapper);

    GongshangxinxiView selectView(@Param("ew") Wrapper<GongshangxinxiEntity> wrapper);

    PageUtils queryPage(Map<String, Object> params, Wrapper<GongshangxinxiEntity> wrapper);
}
























