package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsOrder;

/**
 * 订单Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsOrderService extends IService<BsOrder> {

    /**
     * 查询订单列表
     *
     * @param bsOrder 订单
     * @return 订单集合
     */
    public List<BsOrder> selectBsOrderList(BsOrder bsOrder);

}
