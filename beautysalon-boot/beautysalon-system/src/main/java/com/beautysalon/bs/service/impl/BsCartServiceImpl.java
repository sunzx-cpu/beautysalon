package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsCartMapper;
import com.beautysalon.bs.domain.BsCart;
import com.beautysalon.bs.service.IBsCartService;

/**
 * 购物车Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsCartServiceImpl extends ServiceImpl<BsCartMapper, BsCart> implements IBsCartService {

    @Autowired
    private BsCartMapper bsCartMapper;

    /**
     * 查询购物车列表
     *
     * @param bsCart 购物车
     * @return 购物车
     */
    @Override
    public List<BsCart> selectBsCartList(BsCart bsCart)
    {
        List<BsCart> bsCartList = bsCartMapper.selectList(buildQueryWrapper(bsCart));
        return bsCartList;
    }


    private LambdaQueryWrapper<BsCart> buildQueryWrapper(BsCart query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsCart> lqw = Wrappers.lambdaQuery();
        lqw.eq(StringUtils.isNotBlank(query.getUserId()), BsCart::getUserId, query.getUserId());
        lqw.eq(query.getGoodsId() != null, BsCart::getGoodsId, query.getGoodsId());
        lqw.eq(StringUtils.isNotBlank(query.getCartNum()), BsCart::getCartNum, query.getCartNum());
        lqw.eq(StringUtils.isNotBlank(query.getChecked()), BsCart::getChecked, query.getChecked());
        lqw.orderByDesc(BsCart::getCreateTime);
        return lqw;
    }

}
