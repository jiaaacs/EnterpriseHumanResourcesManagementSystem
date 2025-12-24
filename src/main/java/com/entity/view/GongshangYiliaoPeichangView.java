package com.entity.view;

import com.baomidou.mybatisplus.annotations.TableName;
import com.entity.GongshangYiliaoPeichangEntity;
import org.apache.commons.beanutils.BeanUtils;

import java.io.Serializable;
import java.lang.reflect.InvocationTargetException;

/**
 * 工伤医疗与赔偿
 * 后端返回视图实体辅助类
 */
@TableName("gongshang_yiliao_peichang")
public class GongshangYiliaoPeichangView extends GongshangYiliaoPeichangEntity implements Serializable {
    private static final long serialVersionUID = 1L;

    public GongshangYiliaoPeichangView() {
    }

    public GongshangYiliaoPeichangView(GongshangYiliaoPeichangEntity entity) {
        try {
            BeanUtils.copyProperties(this, entity);
        } catch (IllegalAccessException | InvocationTargetException e) {
            e.printStackTrace();
        }
    }
}
























