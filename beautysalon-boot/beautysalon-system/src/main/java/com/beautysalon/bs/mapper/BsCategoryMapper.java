package com.beautysalon.bs.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.beautysalon.bs.domain.BsCategory;

import java.util.List;

/**
 * 分类Mapper接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface BsCategoryMapper extends BaseMapper<BsCategory> {

    public List<BsCategory> selectBsCategoryList(BsCategory bsCategory);
}
