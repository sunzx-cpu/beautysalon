package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.beautysalon.bs.domain.BsProject;
import com.beautysalon.bs.mapper.BsCategoryMapper;
import com.beautysalon.bs.mapper.BsProjectMapper;
import com.beautysalon.bs.service.IBsProjectService;
import com.beautysalon.common.core.domain.entity.SysUser;
import com.beautysalon.common.utils.StringUtils;
import com.beautysalon.system.mapper.SysUserMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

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
    @Autowired
    private BsCategoryMapper bsCategoryMapper;
    @Autowired
    private SysUserMapper sysUserMapper;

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
        bsProjectList.forEach(item -> {
            item.setCategoryName(bsCategoryMapper.selectById(item.getCategoryId()).getName());
            SysUser user = sysUserMapper.selectUserById(item.getUserId());
            if (user != null) {
                item.setNickName(user.getNickName());
            }
        });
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
        lqw.eq(query.getCategoryId() != null, BsProject::getCategoryId, query.getCategoryId());
        lqw.eq(query.getPrice() != null, BsProject::getPrice, query.getPrice());
        lqw.eq(query.getSort() != null, BsProject::getSort, query.getSort());
        lqw.orderByDesc(BsProject::getCreateTime);
        return lqw;
    }

}
