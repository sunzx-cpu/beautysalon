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
 * 项目对象 bs_project
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_project")
@ApiModel(value = "BsProject", description = "项目实体")
public class BsProject extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private Long id;

    /** 类型 0-项目 1-商品 */
    @Excel(name = "类型 0-项目 1-商品")
    @ApiModelProperty("类型 0-项目 1-商品")
    private String type;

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

    /** 项目详情 */
    @Excel(name = "项目详情")
    @ApiModelProperty("项目详情")
    private String detail;

    /** 分类id */
    @Excel(name = "分类id")
    @ApiModelProperty("分类id")
    private Long categoryId;
    @TableField(exist = false)
    private String categoryName;

    /** 项目价格 */
    @Excel(name = "项目价格")
    @ApiModelProperty("项目价格")
    private BigDecimal price;

    /** 排序 */
    @Excel(name = "排序")
    @ApiModelProperty("排序")
    private Long sort;

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

    private Long userId;
    @TableField(exist = false)
    private String nickName;

}
