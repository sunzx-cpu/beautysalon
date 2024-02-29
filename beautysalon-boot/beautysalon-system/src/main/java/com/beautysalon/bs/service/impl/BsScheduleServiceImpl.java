package com.beautysalon.bs.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import org.springframework.stereotype.Service;
import org.springframework.beans.factory.annotation.Autowired;
import com.beautysalon.common.utils.StringUtils;
import java.util.List;
import java.util.Map;
import com.beautysalon.bs.mapper.BsScheduleMapper;
import com.beautysalon.bs.domain.BsSchedule;
import com.beautysalon.bs.service.IBsScheduleService;

/**
 * 排班Service业务层处理
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Service
public class BsScheduleServiceImpl extends ServiceImpl<BsScheduleMapper, BsSchedule> implements IBsScheduleService {

    @Autowired
    private BsScheduleMapper bsScheduleMapper;

    /**
     * 查询排班列表
     *
     * @param bsSchedule 排班
     * @return 排班
     */
    @Override
    public List<BsSchedule> selectBsScheduleList(BsSchedule bsSchedule)
    {
        List<BsSchedule> bsScheduleList = bsScheduleMapper.selectList(buildQueryWrapper(bsSchedule));
        return bsScheduleList;
    }


    private LambdaQueryWrapper<BsSchedule> buildQueryWrapper(BsSchedule query) {
        Map<String, Object> params = query.getParams();
        LambdaQueryWrapper<BsSchedule> lqw = Wrappers.lambdaQuery();
        lqw.eq(query.getProjectId() != null, BsSchedule::getProjectId, query.getProjectId());
        lqw.eq(query.getWorkDate() != null, BsSchedule::getWorkDate, query.getWorkDate());
        lqw.eq(StringUtils.isNotBlank(query.getStartTime()), BsSchedule::getStartTime, query.getStartTime());
        lqw.eq(StringUtils.isNotBlank(query.getEndTime()), BsSchedule::getEndTime, query.getEndTime());
        lqw.eq(query.getStatus() != null, BsSchedule::getStatus, query.getStatus());
        lqw.orderByDesc(BsSchedule::getCreateTime);
        return lqw;
    }

}
