package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsSchedule;

/**
 * 排班Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsScheduleService extends IService<BsSchedule> {

    /**
     * 查询排班列表
     *
     * @param bsSchedule 排班
     * @return 排班集合
     */
    public List<BsSchedule> selectBsScheduleList(BsSchedule bsSchedule);

}
