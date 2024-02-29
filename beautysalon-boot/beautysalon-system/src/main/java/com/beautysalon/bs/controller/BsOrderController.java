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
import com.beautysalon.bs.domain.BsOrder;
import com.beautysalon.bs.service.IBsOrderService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 订单Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="订单管理")
@RestController
@RequestMapping("/bs/order")
public class BsOrderController extends BaseController
{
    @Autowired
    private IBsOrderService bsOrderService;

    /**
     * 查询订单列表
     */
    @ApiOperation("查询订单列表")
    @PreAuthorize("@ss.hasPermi('bs:order:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsOrder bsOrder)
    {
        startPage();
        List<BsOrder> list = bsOrderService.selectBsOrderList(bsOrder);
        return getDataTable(list);
    }

    /**
     * 导出订单列表
     */
    @ApiOperation("导出订单列表")
    @PreAuthorize("@ss.hasPermi('bs:order:export')")
    @Log(title = "订单", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsOrder bsOrder)
    {
        List<BsOrder> list = bsOrderService.selectBsOrderList(bsOrder);
        ExcelUtil<BsOrder> util = new ExcelUtil<BsOrder>(BsOrder.class);
        util.exportExcel(response, list, "订单数据");
    }

    /**
     * 获取订单详细信息
     */
    @ApiOperation("获取订单详细信息")
    @PreAuthorize("@ss.hasPermi('bs:order:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(bsOrderService.getById(id));
    }

    /**
     * 新增订单
     */
    @ApiOperation("新增订单")
    @PreAuthorize("@ss.hasPermi('bs:order:add')")
    @Log(title = "订单", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsOrder bsOrder)
    {
        return toAjax(bsOrderService.save(bsOrder));
    }

    /**
     * 修改订单
     */
    @ApiOperation("修改订单")
    @PreAuthorize("@ss.hasPermi('bs:order:edit')")
    @Log(title = "订单", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsOrder bsOrder)
    {
        return toAjax(bsOrderService.updateById(bsOrder));
    }

    /**
     * 删除订单
     */
    @ApiOperation("删除订单")
    @PreAuthorize("@ss.hasPermi('bs:order:remove')")
    @Log(title = "订单", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(bsOrderService.removeByIds(Arrays.asList(ids)));
    }
}
