package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsCategory;

/**
 * 分类Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsCategoryService extends IService<BsCategory> {

    /**
     * 查询分类列表
     *
     * @param bsCategory 分类
     * @return 分类集合
     */
    public List<BsCategory> selectBsCategoryList(BsCategory bsCategory);

}
