package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsProjectMapper;
import com.beautysalon.bs.domain.BsProject;
import com.beautysalon.bs.service.IBsProjectService;

/**
 * 项目Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsProjectServiceImpl extends ServiceImpl<BsProjectMapper, BsProject> implements IBsProjectService {

    @Autowired
    private BsProjectMapper bsProjectMapper;

    /**
     * 查询项目列表
     *
     * @param bsProject 项目
     * @return 项目
     */
    @Override
    public List<BsProject> selectBsProjectList(BsProject bsProject)
    {
        List<BsProject> bsProjectList = bsProjectMapper.selectList(buildQueryWrapper(bsProject));
        return bsProjectList;
    }


    private LambdaQueryWrapper<BsProject> buildQueryWrapper(BsProject query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsProject> lqw = Wrappers.lambdaQuery();
        lqw.eq(StringUtils.isNotBlank(query.getType()), BsProject::getType, query.getType());
        lqw.like(StringUtils.isNotBlank(query.getName()), BsProject::getName, query.getName());
        lqw.eq(StringUtils.isNotBlank(query.getImage()), BsProject::getImage, query.getImage());
        lqw.eq(StringUtils.isNotBlank(query.getDescript()), BsProject::getDescript, query.getDescript());
        lqw.eq(StringUtils.isNotBlank(query.getDetail()), BsProject::getDetail, query.getDetail());
        lqw.eq(StringUtils.isNotBlank(query.getCategoryId()), BsProject::getCategoryId, query.getCategoryId());
        lqw.eq(query.getPrice() != null, BsProject::getPrice, query.getPrice());
        lqw.eq(query.getSort() != null, BsProject::getSort, query.getSort());
        lqw.orderByDesc(BsProject::getCreateTime);
        return lqw;
    }

}
