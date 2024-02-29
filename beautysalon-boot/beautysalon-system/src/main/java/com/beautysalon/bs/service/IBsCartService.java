package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsCart;

/**
 * 购物车Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsCartService extends IService<BsCart> {

    /**
     * 查询购物车列表
     *
     * @param bsCart 购物车
     * @return 购物车集合
     */
    public List<BsCart> selectBsCartList(BsCart bsCart);

}
