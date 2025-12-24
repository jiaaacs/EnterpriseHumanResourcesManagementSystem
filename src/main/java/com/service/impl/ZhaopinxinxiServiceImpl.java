package com.service.impl;

import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.ZhaopinxinxiDao;
import com.entity.ZhaopinxinxiEntity;
import com.service.ZhaopinxinxiService;
import com.service.ZhiweiService;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.entity.ZhiweiEntity;

import java.util.List;

@Service("zhaopinxinxiService")
public class ZhaopinxinxiServiceImpl extends ServiceImpl<ZhaopinxinxiDao, ZhaopinxinxiEntity>
        implements ZhaopinxinxiService {

    @Autowired
    private ZhiweiService zhiweiService;

    /**
     * 查询所有正在招聘的岗位（zhaopin_status = 1）
     */
    @Override
    public List<ZhaopinxinxiEntity> getAllRecruiting() {
        List<ZhaopinxinxiEntity> list = baseMapper.selectList(
                new EntityWrapper<ZhaopinxinxiEntity>()
                        .eq("zhaopin_status", 1)
        );
        enrichZhiweiName(list);
        return list;
    }

    /**
     * 根据岗位类型（职位 ID）查询
     */
    @Override
    public List<ZhaopinxinxiEntity> getByZhiweiId(Long zhiweiId) {
        List<ZhaopinxinxiEntity> list = baseMapper.selectList(
                new EntityWrapper<ZhaopinxinxiEntity>()
                        .eq("zhiwei_id", zhiweiId)
        );
        enrichZhiweiName(list);
        return list;
    }

    /**
     * 查询详情
     */
    @Override
    public ZhaopinxinxiEntity getDetail(Long id) {
        ZhaopinxinxiEntity entity = baseMapper.selectById(id);
        enrichZhiweiName(entity);
        return entity;
    }

    /**
     * 管理员新增招聘信息
     */
    @Override
    public Boolean add(ZhaopinxinxiEntity entity) {
        return baseMapper.insert(entity) > 0;
    }

    /**
     * 管理员更新招聘信息
     */
    @Override
    public Boolean update(ZhaopinxinxiEntity entity) {
        return baseMapper.updateById(entity) > 0;
    }

    /**
     * 管理员删除招聘信息
     */
    @Override
    public Boolean delete(Long id) {
        return baseMapper.deleteById(id) > 0;
    }

    /**
     * 管理员查询所有招聘信息（包含关闭的）
     */
    @Override
    public List<ZhaopinxinxiEntity> getAll() {
        List<ZhaopinxinxiEntity> list = baseMapper.selectList(null);
        enrichZhiweiName(list);
        return list;
    }

    /**
     * 按部门查询招聘信息（普通管理员仅查看本部门）
     */
    @Override
    public List<ZhaopinxinxiEntity> getByBumen(String bumen) {
        List<ZhaopinxinxiEntity> list = baseMapper.selectList(
                new EntityWrapper<ZhaopinxinxiEntity>().eq("bumen", bumen)
        );
        enrichZhiweiName(list);
        return list;
    }

    private void enrichZhiweiName(List<ZhaopinxinxiEntity> list) {
        if (list == null) {
            return;
        }
        list.forEach(this::enrichZhiweiName);
    }

    private void enrichZhiweiName(ZhaopinxinxiEntity entity) {
        if (entity == null || entity.getZhiweiId() == null) {
            return;
        }
        ZhiweiEntity<?> zw = zhiweiService.selectById(entity.getZhiweiId());
        if (zw != null) {
            entity.setZhiweiName(zw.getZhiwei());
        }
    }
}
