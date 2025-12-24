package com.entity.view;

import com.entity.TuixiuxinxiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
 

/**
 * 退休信息
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-12-19 15:55:47
 */
@TableName("tuixiuxinxi")
public class TuixiuxinxiView  extends TuixiuxinxiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public TuixiuxinxiView(){
	}
 
 	public TuixiuxinxiView(TuixiuxinxiEntity tuixiuxinxiEntity){
 	try {
			BeanUtils.copyProperties(this, tuixiuxinxiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}


