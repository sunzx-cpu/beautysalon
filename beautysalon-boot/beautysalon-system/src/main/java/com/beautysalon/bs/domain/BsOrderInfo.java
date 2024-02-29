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
 * 订单详情对象 bs_order_info
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_order_info")
@ApiModel(value = "BsOrderInfo", description = "订单详情实体")
public class BsOrderInfo extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private String id;

    /** 订单id */
    @Excel(name = "订单id")
    @ApiModelProperty("订单id")
    private Long orderId;

    /** 项目id */
    @Excel(name = "项目id")
    @ApiModelProperty("项目id")
    private Long projectId;

    /** 项目名称 */
    @Excel(name = "项目名称")
    @ApiModelProperty("项目名称")
    private String name;

    /** 项目图片 */
    @Excel(name = "项目图片")
    @ApiModelProperty("项目图片")
    private String image;

    /** 项目价格 */
    @Excel(name = "项目价格")
    @ApiModelProperty("项目价格")
    private BigDecimal price;

    /** 购买数量 */
    @Excel(name = "购买数量")
    @ApiModelProperty("购买数量")
    private Long payNum;

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

}
