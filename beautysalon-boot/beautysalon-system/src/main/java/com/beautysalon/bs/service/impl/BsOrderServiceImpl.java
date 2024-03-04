package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.beautysalon.bs.domain.BsOrder;
import com.beautysalon.bs.mapper.BsOrderMapper;
import com.beautysalon.bs.service.IBsOrderService;
import com.beautysalon.common.utils.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 订单Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsOrderServiceImpl extends ServiceImpl<BsOrderMapper, BsOrder> implements IBsOrderService {

    @Autowired
    private BsOrderMapper bsOrderMapper;

    /**
     * 查询订单列表
     *
     * @param bsOrder 订单
     * @return 订单
     */
    @Override
    public List<BsOrder> selectBsOrderList(BsOrder bsOrder) {
        List<BsOrder> bsOrderList = bsOrderMapper.selectList(buildQueryWrapper(bsOrder));
        return bsOrderList;
    }


    private LambdaQueryWrapper<BsOrder> buildQueryWrapper(BsOrder query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsOrder> lqw = Wrappers.lambdaQuery();
        lqw.eq(query.getUserId() != null, BsOrder::getUserId, query.getUserId());
        lqw.eq(StringUtils.isNotBlank(query.getOrderNo()), BsOrder::getOrderNo, query.getOrderNo());
        lqw.eq(StringUtils.isNotBlank(query.getOrderType()), BsOrder::getOrderType, query.getOrderType());
        lqw.eq(StringUtils.isNotBlank(query.getStatus()), BsOrder::getStatus, query.getStatus());
        lqw.eq(query.getTotalNum() != null, BsOrder::getTotalNum, query.getTotalNum());
        lqw.eq(query.getTotalPrice() != null, BsOrder::getTotalPrice, query.getTotalPrice());
        lqw.like(StringUtils.isNotBlank(query.getDeliveryName()), BsOrder::getDeliveryName, query.getDeliveryName());
        lqw.eq(StringUtils.isNotBlank(query.getDeliveryPhone()), BsOrder::getDeliveryPhone, query.getDeliveryPhone());
        lqw.eq(StringUtils.isNotBlank(query.getDeliveryAddress()), BsOrder::getDeliveryAddress, query.getDeliveryAddress());
        lqw.eq(query.getScheduleId() != null, BsOrder::getScheduleId, query.getScheduleId());
        lqw.eq(query.getDoctorId() != null, BsOrder::getDoctorId, query.getDoctorId());
        lqw.eq(query.getWorkDate() != null, BsOrder::getWorkDate, query.getWorkDate());
        lqw.eq(StringUtils.isNotBlank(query.getStartTime()), BsOrder::getStartTime, query.getStartTime());
        lqw.eq(StringUtils.isNotBlank(query.getEndTime()), BsOrder::getEndTime, query.getEndTime());
        lqw.orderByDesc(BsOrder::getCreateTime);
        lqw.orderByDesc(BsOrder::getCreateTime);
        return lqw;
    }

}
