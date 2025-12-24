package com.entity.view;

import com.entity.YuangongkaoheEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 员工考核
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-03-06 17:49:05
 */
@TableName("yuangongkaohe")
public class YuangongkaoheView  extends YuangongkaoheEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public YuangongkaoheView(){
	}
 
 	public YuangongkaoheView(YuangongkaoheEntity yuangongkaoheEntity){
 	try {
			BeanUtils.copyProperties(this, yuangongkaoheEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
