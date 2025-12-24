package com.entity.view;

import com.entity.WenjianfenleiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 文件分类
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("wenjianfenlei")
public class WenjianfenleiView  extends WenjianfenleiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public WenjianfenleiView(){
	}
 
 	public WenjianfenleiView(WenjianfenleiEntity wenjianfenleiEntity){
 	try {
			BeanUtils.copyProperties(this, wenjianfenleiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
