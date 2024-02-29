package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsOrderInfo;

/**
 * 订单详情Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsOrderInfoService extends IService<BsOrderInfo> {

    /**
     * 查询订单详情列表
     *
     * @param bsOrderInfo 订单详情
     * @return 订单详情集合
     */
    public List<BsOrderInfo> selectBsOrderInfoList(BsOrderInfo bsOrderInfo);

}
