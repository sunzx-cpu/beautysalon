package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.beautysalon.bs.domain.BsCategory;
import com.beautysalon.bs.mapper.BsCategoryMapper;
import com.beautysalon.bs.service.IBsCategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 分类Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsCategoryServiceImpl extends ServiceImpl<BsCategoryMapper, BsCategory> implements IBsCategoryService {

    @Autowired
    private BsCategoryMapper bsCategoryMapper;

    /**
     * 查询分类列表
     *
     * @param bsCategory 分类
     * @return 分类
     */
    @Override
    public List<BsCategory> selectBsCategoryList(BsCategory bsCategory) {
        return bsCategoryMapper.selectBsCategoryList(bsCategory);
    }

}
