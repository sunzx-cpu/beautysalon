package com.beautysalon.bs.controller;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.util.IdUtil;
import com.baomidou.mybatisplus.core.toolkit.Wrappers;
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

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.*;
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
    @Autowired
    private IBsCartService bsCartService;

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
        sysUserService.updateUserStatus(user);
        bsOrder.setUserId(getUserId());
        BsSchedule schedule = bsScheduleService.getById(bsOrder.getScheduleId());
        schedule.setStatus("1");
        bsScheduleService.updateById(schedule);
        BsProject project = bsProjectService.getById(bsOrder.getProjectId());
        bsOrder.setDoctorId(project.getUserId());
        bsOrder.setOrderType("0");
        bsOrder.setStatus("1");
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
            SysUser doctor = sysUserService.selectUserById(item.getDoctorId());
            SysUser user = sysUserService.selectUserById(item.getUserId());
            item.setDoctorName(doctor.getNickName());
            item.setNickName(user.getNickName());
            item.setSex(user.getSex());
            item.setAge(user.getAge());
            item.setSkin(user.getSkin());
            item.setAllergyHistory(user.getAllergyHistory());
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
        sysUserService.updateUserStatus(user);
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
        BsOrder bsOrder = bsOrderService.getById(bsAppraise.getOrderId());
        bsOrder.setIsEvaluate("1");
        bsAppraise.setDoctorId(bsOrder.getDoctorId());
        bsAppraiseService.save(bsAppraise);
        bsOrderService.updateById(bsOrder);
        return success("评价成功");
    }

    /**
     * 查询医师列表
     */
    @ApiOperation("查询医师列表")
    @GetMapping("/doctorList")
    public TableDataInfo doctorList(SysUser user) {
        startPage();
        user.setRoleId(100L);
        List<SysUser> list = sysUserService.selectDoctorList(user);
        if (list.size() > 0) {
            list.forEach(item -> {
                List<BsAppraise> appraiseList = bsAppraiseService.list(Wrappers.<BsAppraise>lambdaQuery()
                        .eq(BsAppraise::getDoctorId, item.getUserId())
                        .eq(BsAppraise::getType, "0"));
                if (appraiseList.size() > 0) {
                    item.setScore((int) appraiseList.stream().mapToInt(BsAppraise::getScore).summaryStatistics().getAverage());
                }
            });
            list = list.stream().sorted(Comparator.comparing(SysUser::getScore).reversed()).collect(Collectors.toList());
        }
        return getDataTable(list);
    }

    /**
     * 添加留言
     */
    @ApiOperation("添加留言")
    @PostMapping("/addMessage")
    @Transactional
    public AjaxResult addMessage(@RequestBody BsAppraise bsAppraise) {
        bsAppraise.setUserId(getUserId());
        bsAppraise.setType("2");
        bsAppraiseService.save(bsAppraise);
        return success("留言成功");
    }

    /**
     * 查询留言列表
     */
    @ApiOperation("查询留言列表")
    @GetMapping("/messageList")
    public AjaxResult messageList(BsAppraise bsAppraise) {
        bsAppraise.setType("2");
        if (sysRoleService.selectRolePermissionByUserId(getUserId()).contains("doctor")) {
            bsAppraise.setDoctorId(getUserId());
        } else {
            bsAppraise.setUserId(getUserId());
        }
        List<BsAppraise> list = bsAppraiseService.selectBsAppraiseList(bsAppraise);
        list.forEach(item -> {
            SysUser user = sysUserService.selectUserById(item.getUserId());
            item.setNickName(user.getNickName());
            item.setAvatar(user.getAvatar());
            List<BsAppraise> appraiseList = bsAppraiseService.list(Wrappers.<BsAppraise>lambdaQuery()
                    .eq(BsAppraise::getParentId, item.getId()));
            item.setChildrenList(appraiseList);
            appraiseList.forEach(item1 -> {
                SysUser user1 = sysUserService.selectUserById(item1.getUserId());
                item1.setNickName(user1.getNickName());
                item1.setAvatar(user1.getAvatar());
            });
        });
        return success(list);
    }

    /**
     * 创建订单
     */
    @ApiOperation("创建订单")
    @PostMapping("/createOrder")
    @Transactional
    public AjaxResult createOrder(@RequestBody List<BsOrder> bsOrders,
                                  @RequestParam("totalPrice") BigDecimal totalPrice) {
        // 扣除余额
        SysUser user = sysUserService.selectUserById(getUserId());
        if (user.getBalance().compareTo(totalPrice) < 0) {
            return success("余额不足，请充值");
        }
        user.setBalance(user.getBalance().subtract(totalPrice));
        sysUserService.updateUserStatus(user);
        bsOrders.forEach(bsOrder -> {
            bsOrder.setUserId(getUserId());
            BsProject project = bsProjectService.getById(bsOrder.getProjectId());
            bsOrder.setDoctorId(project.getUserId());
            bsOrder.setOrderType("1");
            bsOrder.setStatus("1");
            bsOrder.setTotalNum(1L);
            bsOrder.setOrderNo(IdUtil.getSnowflakeNextIdStr());
            bsOrderService.save(bsOrder);
            if (bsOrder.getCartId() != null) {
                bsCartService.removeById(bsOrder.getCartId());
            }
        });
        return success("下单成功");
    }

    /**
     * 新增购物车
     */
    @ApiOperation("新增购物车")
    @PostMapping("/addCart")
    public AjaxResult addCart(@RequestBody BsCart bsCart) {
        bsCart.setUserId(getUserId());
        bsCartService.save(bsCart);
        return success("已加入购物车");
    }

    /**
     * 删除购物车
     */
    @ApiOperation("删除购物车")
    @DeleteMapping("/deleteCart/{ids}")
    public AjaxResult deleteCart(@PathVariable String[] ids) {
        bsCartService.removeByIds(Arrays.asList(ids));
        return success("已删除购物车");
    }

    /**
     * 查询购物车列表
     */
    @ApiOperation("查询购物车列表")
    @GetMapping("/cartList")
    public TableDataInfo cartList(BsCart bsCart) {
        startPage();
        List<BsCart> list = bsCartService.selectBsCartList(bsCart);
        list.forEach(item -> {
            BsProject goods = bsProjectService.getById(item.getGoodsId());
            item.setImage(goods.getImage());
            item.setName(goods.getName());
            item.setPrice(goods.getPrice());
            item.setDescript(goods.getDescript());
        });
        return getDataTable(list);
    }

    /**
     * 查询订单列表
     */
    @ApiOperation("查询订单列表")
    @GetMapping("/orderList")
    public TableDataInfo orderList(BsOrder bsOrder) {
        startPage();
        bsOrder.setUserId(getUserId());
        List<BsOrder> list = bsOrderService.selectBsOrderList(bsOrder);
        List<BsAppointmentVo> appointmentVoList = BeanUtil.copyToList(list, BsAppointmentVo.class);
        appointmentVoList.forEach(item -> {
            BsProject project = bsProjectService.getById(item.getProjectId());
            item.setName(project.getName());
            item.setImage(project.getImage());
            item.setDescript(project.getDescript());
        });
        return getDataTable(appointmentVoList);
    }
}
