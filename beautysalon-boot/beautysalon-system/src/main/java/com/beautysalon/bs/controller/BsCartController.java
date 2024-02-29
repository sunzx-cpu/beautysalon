package com.beautysalon.bs.controller;

import java.util.List;
import java.util.Arrays;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import com.beautysalon.common.annotation.Log;
import com.beautysalon.common.core.controller.BaseController;
import com.beautysalon.common.core.domain.AjaxResult;
import com.beautysalon.common.enums.BusinessType;
import com.beautysalon.bs.domain.BsCart;
import com.beautysalon.bs.service.IBsCartService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 购物车Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="购物车管理")
@RestController
@RequestMapping("/bs/cart")
public class BsCartController extends BaseController
{
    @Autowired
    private IBsCartService bsCartService;

    /**
     * 查询购物车列表
     */
    @ApiOperation("查询购物车列表")
    @PreAuthorize("@ss.hasPermi('bs:cart:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsCart bsCart)
    {
        startPage();
        List<BsCart> list = bsCartService.selectBsCartList(bsCart);
        return getDataTable(list);
    }

    /**
     * 导出购物车列表
     */
    @ApiOperation("导出购物车列表")
    @PreAuthorize("@ss.hasPermi('bs:cart:export')")
    @Log(title = "购物车", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsCart bsCart)
    {
        List<BsCart> list = bsCartService.selectBsCartList(bsCart);
        ExcelUtil<BsCart> util = new ExcelUtil<BsCart>(BsCart.class);
        util.exportExcel(response, list, "购物车数据");
    }

    /**
     * 获取购物车详细信息
     */
    @ApiOperation("获取购物车详细信息")
    @PreAuthorize("@ss.hasPermi('bs:cart:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(bsCartService.getById(id));
    }

    /**
     * 新增购物车
     */
    @ApiOperation("新增购物车")
    @PreAuthorize("@ss.hasPermi('bs:cart:add')")
    @Log(title = "购物车", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsCart bsCart)
    {
        return toAjax(bsCartService.save(bsCart));
    }

    /**
     * 修改购物车
     */
    @ApiOperation("修改购物车")
    @PreAuthorize("@ss.hasPermi('bs:cart:edit')")
    @Log(title = "购物车", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsCart bsCart)
    {
        return toAjax(bsCartService.updateById(bsCart));
    }

    /**
     * 删除购物车
     */
    @ApiOperation("删除购物车")
    @PreAuthorize("@ss.hasPermi('bs:cart:remove')")
    @Log(title = "购物车", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(bsCartService.removeByIds(Arrays.asList(ids)));
    }
}
