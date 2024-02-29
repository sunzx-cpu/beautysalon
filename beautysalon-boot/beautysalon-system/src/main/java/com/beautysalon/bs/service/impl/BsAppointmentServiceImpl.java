package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsAppointmentMapper;
import com.beautysalon.bs.domain.BsAppointment;
import com.beautysalon.bs.service.IBsAppointmentService;

/**
 * 预约Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsAppointmentServiceImpl extends ServiceImpl<BsAppointmentMapper, BsAppointment> implements IBsAppointmentService {

    @Autowired
    private BsAppointmentMapper bsAppointmentMapper;

    /**
     * 查询预约列表
     *
     * @param bsAppointment 预约
     * @return 预约
     */
    @Override
    public List<BsAppointment> selectBsAppointmentList(BsAppointment bsAppointment)
    {
        List<BsAppointment> bsAppointmentList = bsAppointmentMapper.selectList(buildQueryWrapper(bsAppointment));
        return bsAppointmentList;
    }


    private LambdaQueryWrapper<BsAppointment> buildQueryWrapper(BsAppointment query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsAppointment> lqw = Wrappers.lambdaQuery();
        lqw.eq(query.getScheduleId() != null, BsAppointment::getScheduleId, query.getScheduleId());
        lqw.eq(query.getUserId() != null, BsAppointment::getUserId, query.getUserId());
        lqw.eq(query.getWorkDate() != null, BsAppointment::getWorkDate, query.getWorkDate());
        lqw.eq(StringUtils.isNotBlank(query.getStartTime()), BsAppointment::getStartTime, query.getStartTime());
        lqw.eq(StringUtils.isNotBlank(query.getEndTime()), BsAppointment::getEndTime, query.getEndTime());
        lqw.orderByDesc(BsAppointment::getCreateTime);
        return lqw;
    }

}
