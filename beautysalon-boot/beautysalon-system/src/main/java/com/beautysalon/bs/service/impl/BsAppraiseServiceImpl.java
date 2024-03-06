package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.beautysalon.bs.domain.BsAppraise;
import com.beautysalon.bs.mapper.BsAppraiseMapper;
import com.beautysalon.bs.service.IBsAppraiseService;
import com.beautysalon.common.utils.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 评价Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsAppraiseServiceImpl extends ServiceImpl<BsAppraiseMapper, BsAppraise> implements IBsAppraiseService {

    @Autowired
    private BsAppraiseMapper bsAppraiseMapper;

    /**
     * 查询评价列表
     *
     * @param bsAppraise 评价
     * @return 评价
     */
    @Override
    public List<BsAppraise> selectBsAppraiseList(BsAppraise bsAppraise)
    {
        List<BsAppraise> bsAppraiseList = bsAppraiseMapper.selectList(buildQueryWrapper(bsAppraise));
        return bsAppraiseList;
    }


    private LambdaQueryWrapper<BsAppraise> buildQueryWrapper(BsAppraise query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsAppraise> lqw = Wrappers.lambdaQuery();
        lqw.eq(StringUtils.isNotBlank(query.getType()), BsAppraise::getType, query.getType());
        if (StringUtils.isNotBlank(query.getType())) {
            if (query.getType().equals("2")) {
                lqw.isNull(BsAppraise::getParentId);
            } else {
                lqw.eq(query.getParentId() != null, BsAppraise::getParentId, query.getParentId());
            }
        }
        lqw.eq(query.getUserId() != null, BsAppraise::getUserId, query.getUserId());
        lqw.eq(query.getDoctorId() != null, BsAppraise::getDoctorId, query.getDoctorId());
        lqw.eq(StringUtils.isNotBlank(query.getOrderId()), BsAppraise::getOrderId, query.getOrderId());
        lqw.eq(StringUtils.isNotBlank(query.getProjectId()), BsAppraise::getProjectId, query.getProjectId());
        lqw.eq(query.getScore() != null, BsAppraise::getScore, query.getScore());
        lqw.eq(StringUtils.isNotBlank(query.getComment()), BsAppraise::getComment, query.getComment());
        lqw.eq(StringUtils.isNotBlank(query.getPics()), BsAppraise::getPics, query.getPics());
        lqw.orderByDesc(BsAppraise::getCreateTime);
        return lqw;
    }

}
