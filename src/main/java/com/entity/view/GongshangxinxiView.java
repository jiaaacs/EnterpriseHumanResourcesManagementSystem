package com.entity.view;

import com.entity.GongshangxinxiEntity;
import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;

import java.io.Serializable;
import java.lang.reflect.InvocationTargetException;

/**
 * 工伤信息
 * 后端返回视图实体辅助类
 */
@TableName("gongshangxinxi")
public class GongshangxinxiView extends GongshangxinxiEntity implements Serializable {
    private static final long serialVersionUID = 1L;

    public GongshangxinxiView() {
    }

    public GongshangxinxiView(GongshangxinxiEntity gongshangxinxiEntity) {
        try {
            BeanUtils.copyProperties(this, gongshangxinxiEntity);
        } catch (IllegalAccessException | InvocationTargetException e) {
            e.printStackTrace();
        }
    }
}
























