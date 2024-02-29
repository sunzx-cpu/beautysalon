package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsProject;

/**
 * 项目Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsProjectService extends IService<BsProject> {

    /**
     * 查询项目列表
     *
     * @param bsProject 项目
     * @return 项目集合
     */
    public List<BsProject> selectBsProjectList(BsProject bsProject);

}
