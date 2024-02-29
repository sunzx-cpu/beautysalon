package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsAppraise;

/**
 * 评价Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsAppraiseService extends IService<BsAppraise> {

    /**
     * 查询评价列表
     *
     * @param bsAppraise 评价
     * @return 评价集合
     */
    public List<BsAppraise> selectBsAppraiseList(BsAppraise bsAppraise);

}
