package com.beautysalon.bs.service;

import java.util.List;
import com.baomidou.mybatisplus.extension.service.IService;
import com.beautysalon.bs.domain.BsAppointment;

/**
 * 预约Service接口
 *
 * @author ruoyi
 * @date 2024-02-29
 */
public interface IBsAppointmentService extends IService<BsAppointment> {

    /**
     * 查询预约列表
     *
     * @param bsAppointment 预约
     * @return 预约集合
     */
    public List<BsAppointment> selectBsAppointmentList(BsAppointment bsAppointment);

}
