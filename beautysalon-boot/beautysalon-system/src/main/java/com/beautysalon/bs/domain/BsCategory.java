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

import java.util.ArrayList;
import java.util.List;

/**
 * 分类对象 bs_category
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_category")
@ApiModel(value = "BsCategory", description = "分类实体")
public class BsCategory extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private String id;

    /** 类型 0-项目 1-商品 */
    @Excel(name = "类型 0-项目 1-商品")
    @ApiModelProperty("类型 0-项目 1-商品")
    private String type;

    /** 名称 */
    @Excel(name = "名称")
    @ApiModelProperty("名称")
    private String name;

    /** 父类别 */
    @Excel(name = "父类别")
    @ApiModelProperty("父类别")
    private Long pid;

    /** 顺序 */
    @Excel(name = "顺序")
    @ApiModelProperty("顺序")
    private Long sort;

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

    private String cover;

    /** 子菜单 */
    @TableField(exist = false)
    private List<BsCategory> children = new ArrayList<BsCategory>();
}
