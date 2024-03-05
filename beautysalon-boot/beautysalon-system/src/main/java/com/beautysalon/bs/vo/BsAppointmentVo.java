package com.beautysalon.bs.vo;

import com.beautysalon.common.annotation.Excel;
import com.beautysalon.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;

import java.math.BigDecimal;
import java.util.Date;

@Data
public class BsAppointmentVo extends BaseEntity {

    /** 主键 */
    @ApiModelProperty("主键")
    private Long id;

    /** 用户id */
    @Excel(name = "项目id")
    @ApiModelProperty("项目id")
    private Long projectId;

    /** 用户id */
    @Excel(name = "用户id")
    @ApiModelProperty("用户id")
    private Long userId;

    /** 订单号 */
    @Excel(name = "订单号")
    @ApiModelProperty("订单号")
    private String orderNo;

    /** 订单类型 0-项目 1-商品 */
    @Excel(name = "订单类型 0-项目 1-商品")
    @ApiModelProperty("订单类型 0-项目 1-商品")
    private String orderType;

    /** 订单状态 0待支付 1已支付 2已完成 3已取消 */
    @Excel(name = "订单状态 0待支付 1已支付 2已完成 3已取消")
    @ApiModelProperty("订单状态 0待支付 1已支付 2已完成 3已取消")
    private String status;

    /** 订单总数 */
    @Excel(name = "订单总数")
    @ApiModelProperty("订单总数")
    private Long totalNum;

    /** 订单总价 */
    @Excel(name = "订单总价")
    @ApiModelProperty("订单总价")
    private BigDecimal totalPrice;

    /** 收货人姓名 */
    @Excel(name = "收货人姓名")
    @ApiModelProperty("收货人姓名")
    private String deliveryName;

    /** 收货人电话 */
    @Excel(name = "收货人电话")
    @ApiModelProperty("收货人电话")
    private String deliveryPhone;

    /** 收货人地址 */
    @Excel(name = "收货人地址")
    @ApiModelProperty("收货人地址")
    private String deliveryAddress;

    /** 排班id */
    @Excel(name = "排班id")
    @ApiModelProperty("排班id")
    private Long scheduleId;

    /** 排班日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "排班日期", width = 30, dateFormat = "yyyy-MM-dd")
    @ApiModelProperty("排班日期")
    private Date workDate;

    /** 开始时间 */
    @Excel(name = "开始时间")
    @ApiModelProperty("开始时间")
    private String startTime;

    /** 结束时间 */
    @Excel(name = "结束时间")
    @ApiModelProperty("结束时间")
    private String endTime;

    /** 名称 */
    @Excel(name = "名称")
    @ApiModelProperty("名称")
    private String name;

    /** 项目图片 */
    @Excel(name = "项目图片")
    @ApiModelProperty("项目图片")
    private String image;

    /** 项目简介 */
    @Excel(name = "项目简介")
    @ApiModelProperty("项目简介")
    private String descript;

    private Long doctorId;
    private String doctorName;
    private String isEvaluate;
    private String nickName;
    private String sex;
    private Integer age;
    private String skin;
    private String allergyHistory;
}
