package com.entity.view;

import com.entity.LaodonghetongEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 劳动合同
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-12-19 16:00:00
 */
@TableName("laodonghetong")
public class LaodonghetongView  extends LaodonghetongEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public LaodonghetongView(){
	}
 
 	public LaodonghetongView(LaodonghetongEntity laodonghetongEntity){
 	try {
			BeanUtils.copyProperties(this, laodonghetongEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}


