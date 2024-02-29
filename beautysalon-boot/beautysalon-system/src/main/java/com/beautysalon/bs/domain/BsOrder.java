package com.beautysalon.bs.domain;

import java.math.BigDecimal;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import lombok.experimental.Accessors;
import com.beautysalon.common.annotation.Excel;
import com.beautysalon.common.core.domain.BaseEntity;

/**
 * 订单对象 bs_order
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_order")
@ApiModel(value = "BsOrder", description = "订单实体")
public class BsOrder extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private Long id;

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

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

}
