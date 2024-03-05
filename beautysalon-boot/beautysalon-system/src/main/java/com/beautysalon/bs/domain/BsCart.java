package com.beautysalon.bs.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.beautysalon.common.annotation.Excel;
import com.beautysalon.common.core.domain.BaseEntity;
import io.swagger.annotations.ApiModel;
import io.swagger.annotations.ApiModelProperty;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import lombok.experimental.Accessors;

import java.math.BigDecimal;

/**
 * 购物车对象 bs_cart
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_cart")
@ApiModel(value = "BsCart", description = "购物车实体")
public class BsCart extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private Long id;

    /** 用户ID */
    @Excel(name = "用户ID")
    @ApiModelProperty("用户ID")
    private Long userId;

    /** 商品id */
    @Excel(name = "商品id")
    @ApiModelProperty("商品id")
    private Long goodsId;

    /** 商品数量 */
    @Excel(name = "商品数量")
    @ApiModelProperty("商品数量")
    private String cartNum;

    /** 是否选中购物车 0-未选中 1-已选中 */
    @Excel(name = "是否选中购物车 0-未选中 1-已选中")
    @ApiModelProperty("是否选中购物车 0-未选中 1-已选中")
    private String checked;

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

    /** 名称 */
    @TableField(exist = false)
    private String name;

    /** 项目图片 */
    @TableField(exist = false)
    private String image;

    /** 项目简介 */
    @TableField(exist = false)
    private String descript;

    @TableField(exist = false)
    private BigDecimal price;

}
