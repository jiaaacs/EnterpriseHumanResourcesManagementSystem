package com.service;

import com.entity.ZhaopinxinxiEntity;

import java.util.List;

public interface ZhaopinxinxiService {

    List<ZhaopinxinxiEntity> getAllRecruiting();

    List<ZhaopinxinxiEntity> getByZhiweiId(Long zhiweiId);

    ZhaopinxinxiEntity getDetail(Long id);

    // 管理员端新增、修改、删除
    Boolean add(ZhaopinxinxiEntity entity);

    Boolean update(ZhaopinxinxiEntity entity);

    Boolean delete(Long id);

    // 管理员端查询所有
    List<ZhaopinxinxiEntity> getAll();

    // 按部门查询（用于普通管理员按本部门查看）
    List<ZhaopinxinxiEntity> getByBumen(String bumen);
}
