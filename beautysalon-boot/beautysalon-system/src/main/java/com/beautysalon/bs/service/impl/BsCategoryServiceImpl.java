package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsCategoryMapper;
import com.beautysalon.bs.domain.BsCategory;
import com.beautysalon.bs.service.IBsCategoryService;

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
    public List<BsCategory> selectBsCategoryList(BsCategory bsCategory)
    {
        List<BsCategory> bsCategoryList = bsCategoryMapper.selectList(buildQueryWrapper(bsCategory));
        return bsCategoryList;
    }


    private LambdaQueryWrapper<BsCategory> buildQueryWrapper(BsCategory query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsCategory> lqw = Wrappers.lambdaQuery();
        lqw.eq(StringUtils.isNotBlank(query.getType()), BsCategory::getType, query.getType());
        lqw.like(StringUtils.isNotBlank(query.getName()), BsCategory::getName, query.getName());
        lqw.eq(StringUtils.isNotBlank(query.getPid()), BsCategory::getPid, query.getPid());
        lqw.eq(query.getSort() != null, BsCategory::getSort, query.getSort());
        lqw.orderByDesc(BsCategory::getCreateTime);
        return lqw;
    }

}
