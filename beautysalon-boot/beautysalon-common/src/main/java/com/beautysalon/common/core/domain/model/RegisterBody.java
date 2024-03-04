package com.beautysalon.common.core.domain.model;

import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 用户注册对象
 *
 * @author ruoyi
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class RegisterBody extends LoginBody {
    private String sex;
    private String phonenumber;
    private Integer age;
    private String skin;
    private String allergyHistory;
}
