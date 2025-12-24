package com.service.impl;

import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.dao.ZhaopinToudiDao;
import com.entity.ZhaopinToudiEntity;
import com.service.ZhaopinToudiService;
import org.springframework.stereotype.Service;

@Service("zhaopinToudiService")
public class ZhaopinToudiServiceImpl extends ServiceImpl<ZhaopinToudiDao, ZhaopinToudiEntity> implements ZhaopinToudiService {
}


