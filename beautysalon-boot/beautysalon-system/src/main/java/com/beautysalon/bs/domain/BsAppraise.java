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

import java.util.List;

/**
 * 评价对象 bs_appraise
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Data
@ToString
@NoArgsConstructor
@Accessors(chain = true)
@TableName("bs_appraise")
@ApiModel(value = "BsAppraise", description = "评价实体")
public class BsAppraise extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键 */
    @TableId(type= IdType.AUTO)
    @ApiModelProperty("主键")
    private String id;

    /** 类型 0评价 1回复 2留言 */
    @Excel(name = "类型 0评价 1回复 2留言")
    @ApiModelProperty("类型 0评价 1回复 2留言")
    private String type;

    /** 父评价id */
    @Excel(name = "父评价id")
    @ApiModelProperty("父评价id")
    private Long parentId;

    /** 用户id */
    @Excel(name = "用户id")
    @ApiModelProperty("用户id")
    private Long userId;
    @TableField(exist = false)
    private String nickName;
    @TableField(exist = false)
    private String avatar;

    /** 订单id */
    @Excel(name = "订单id")
    @ApiModelProperty("订单id")
    private String orderId;

    /** 项目id */
    @Excel(name = "项目id")
    @ApiModelProperty("项目id")
    private String projectId;

    /** 分数 */
    @Excel(name = "分数")
    @ApiModelProperty("分数")
    private Integer score;

    /** 评论内容 */
    @Excel(name = "评论内容")
    @ApiModelProperty("评论内容")
    private String comment;

    /** 评论图片 */
    @Excel(name = "评论图片")
    @ApiModelProperty("评论图片")
    private String pics;

    /** 删除标志（0代表存在 2代表删除） */
    @ApiModelProperty("删除标志（0代表存在 2代表删除）")
    private String delFlag;

    private Long doctorId;

    @TableField(exist = false)
    List<BsAppraise> childrenList;

}
