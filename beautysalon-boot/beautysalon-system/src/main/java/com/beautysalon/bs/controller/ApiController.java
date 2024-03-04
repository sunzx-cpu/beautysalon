package com.beautysalon.bs.controller;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.util.IdUtil;
import com.beautysalon.bs.domain.*;
import com.beautysalon.bs.service.*;
import com.beautysalon.bs.vo.BsAppointmentVo;
import com.beautysalon.common.core.controller.BaseController;
import com.beautysalon.common.core.domain.AjaxResult;
import com.beautysalon.common.core.domain.entity.SysUser;
import com.beautysalon.common.core.page.TableDataInfo;
import com.beautysalon.system.service.ISysRoleService;
import com.beautysalon.system.service.ISysUserService;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/app")
public class ApiController extends BaseController {
    @Autowired
    private IBsCategoryService bsCategoryService;
    @Autowired
    private IBsProjectService bsProjectService;
    @Autowired
    private IBsScheduleService bsScheduleService;
    @Autowired
    private IBsOrderService bsOrderService;
    @Autowired
    private ISysUserService sysUserService;
    @Autowired
    private ISysRoleService sysRoleService;
    @Autowired
    private IBsAppraiseService bsAppraiseService;

    /**
     * 查询分类列表
     */
    @ApiOperation("查询分类列表")
    @GetMapping("/categoryList")
    public AjaxResult categoryList(BsCategory bsCategory) {
        List<BsCategory> list = bsCategoryService.selectBsCategoryList(bsCategory);
        return success(list);
    }

    /**
     * 查询项目列表
     */
    @ApiOperation("查询项目列表")
    @GetMapping("/projectList")
    public TableDataInfo projectList(BsProject bsProject) {
        startPage();
        List<BsProject> list = bsProjectService.selectBsProjectList(bsProject);
        return getDataTable(list);
    }

    /**
     * 查询排班列表
     */
    @ApiOperation("查询排班列表")
    @GetMapping("/scheduleList")
    public AjaxResult scheduleList(BsSchedule bsSchedule) {
        List<BsSchedule> list = bsScheduleService.selectBsScheduleList(bsSchedule);
        Map<String, Object> map = new HashMap<>();
        map.put("dateArr", list.stream().map(m -> {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd");
            return simpleDateFormat.format(m.getWorkDate());
        }).distinct().collect(Collectors.toList()));
        map.put("scheduleList", list.stream().collect(Collectors.groupingBy(g -> {
            SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd");
            return simpleDateFormat.format(g.getWorkDate());
        })));
        return success(map);
    }

    /**
     * 新增预约
     */
    @ApiOperation("新增预约")
    @PostMapping("/addAppointment")
    @Transactional
    public AjaxResult addAppointment(@RequestBody BsOrder bsOrder) {
        // 扣除余额
        SysUser user = sysUserService.selectUserById(getUserId());
        if (user.getBalance().compareTo(bsOrder.getTotalPrice()) < 0) {
            return success("余额不足，请充值");
        }
        user.setBalance(user.getBalance().subtract(bsOrder.getTotalPrice()));
        sysUserService.updateUser(user);
        bsOrder.setUserId(getUserId());
        BsSchedule schedule = bsScheduleService.getById(bsOrder.getScheduleId());
        schedule.setStatus("1");
        bsScheduleService.updateById(schedule);
        BsProject project = bsProjectService.getById(bsOrder.getProjectId());
        bsOrder.setDoctorId(project.getUserId());
        bsOrder.setOrderType("0");
        bsOrder.setStatus("0");
        bsOrder.setTotalNum(0L);
        bsOrder.setWorkDate(schedule.getWorkDate());
        bsOrder.setStartTime(schedule.getStartTime());
        bsOrder.setEndTime(schedule.getEndTime());
        bsOrder.setOrderNo(IdUtil.getSnowflakeNextIdStr());
        bsOrderService.save(bsOrder);
        return success("预约成功");
    }

    /**
     * 查询预约列表
     */
    @ApiOperation("查询预约列表")
    @GetMapping("/appointmentList")
    public TableDataInfo appointmentList(BsOrder bsOrder) {
        startPage();
        if (sysRoleService.selectRolePermissionByUserId(getUserId()).contains("doctor")) {
            bsOrder.setDoctorId(getUserId());
        } else {
            bsOrder.setUserId(getUserId());
        }
        List<BsOrder> list = bsOrderService.selectBsOrderList(bsOrder);
        List<BsAppointmentVo> appointmentVoList = BeanUtil.copyToList(list, BsAppointmentVo.class);
        appointmentVoList.forEach(item -> {
            BsProject project = bsProjectService.getById(item.getProjectId());
            item.setName(project.getName());
            item.setImage(project.getImage());
            item.setDescript(project.getDescript());
            item.setDoctorName(sysUserService.selectUserById(item.getDoctorId()).getNickName());
        });
        return getDataTable(appointmentVoList);
    }

    /**
     * 取消预约
     */
    @ApiOperation("取消预约")
    @PostMapping("/cancelAppointment")
    @Transactional
    public AjaxResult cancelAppointment(@RequestBody BsOrder bsOrder) {
        bsOrder = bsOrderService.getById(bsOrder.getId());
        // 恢复余额
        SysUser user = sysUserService.selectUserById(getUserId());
        user.setBalance(user.getBalance().add(bsOrder.getTotalPrice()));
        sysUserService.updateUser(user);
        bsOrder.setStatus("3");
        bsOrderService.updateById(bsOrder);
        return success("取消成功");
    }

    /**
     * 完成预约
     */
    @ApiOperation("完成预约")
    @PostMapping("/completeAppointment")
    public AjaxResult completeAppointment(@RequestBody BsOrder bsOrder) {
        bsOrder = bsOrderService.getById(bsOrder.getId());
        bsOrder.setStatus("2");
        bsOrderService.updateById(bsOrder);
        return success("已完成预约");
    }

    /**
     * 添加评价
     */
    @ApiOperation("添加评价")
    @PostMapping("/addEvaluate")
    @Transactional
    public AjaxResult addEvaluate(@RequestBody BsAppraise bsAppraise) {
        bsAppraise.setUserId(getUserId());
        bsAppraise.setType("0");
        bsAppraiseService.save(bsAppraise);
        BsOrder bsOrder = bsOrderService.getById(bsAppraise.getOrderId());
        bsOrder.setIsEvaluate("1");
        bsOrderService.updateById(bsOrder);
        return success("评价成功");
    }
}
