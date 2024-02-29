package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsOrderInfoMapper;
import com.beautysalon.bs.domain.BsOrderInfo;
import com.beautysalon.bs.service.IBsOrderInfoService;

/**
 * 订单详情Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsOrderInfoServiceImpl extends ServiceImpl<BsOrderInfoMapper, BsOrderInfo> implements IBsOrderInfoService {

    @Autowired
    private BsOrderInfoMapper bsOrderInfoMapper;

    /**
     * 查询订单详情列表
     *
     * @param bsOrderInfo 订单详情
     * @return 订单详情
     */
    @Override
    public List<BsOrderInfo> selectBsOrderInfoList(BsOrderInfo bsOrderInfo)
    {
        List<BsOrderInfo> bsOrderInfoList = bsOrderInfoMapper.selectList(buildQueryWrapper(bsOrderInfo));
        return bsOrderInfoList;
    }


    private LambdaQueryWrapper<BsOrderInfo> buildQueryWrapper(BsOrderInfo query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsOrderInfo> lqw = Wrappers.lambdaQuery();
        lqw.eq(query.getOrderId() != null, BsOrderInfo::getOrderId, query.getOrderId());
        lqw.eq(query.getProjectId() != null, BsOrderInfo::getProjectId, query.getProjectId());
        lqw.like(StringUtils.isNotBlank(query.getName()), BsOrderInfo::getName, query.getName());
        lqw.eq(StringUtils.isNotBlank(query.getImage()), BsOrderInfo::getImage, query.getImage());
        lqw.eq(query.getPrice() != null, BsOrderInfo::getPrice, query.getPrice());
        lqw.eq(query.getPayNum() != null, BsOrderInfo::getPayNum, query.getPayNum());
        lqw.orderByDesc(BsOrderInfo::getCreateTime);
        return lqw;
    }

}
