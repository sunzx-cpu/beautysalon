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
import com.beautysalon.bs.domain.BsOrderInfo;
import com.beautysalon.bs.service.IBsOrderInfoService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 订单详情Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="订单详情管理")
@RestController
@RequestMapping("/bs/info")
public class BsOrderInfoController extends BaseController
{
    @Autowired
    private IBsOrderInfoService bsOrderInfoService;

    /**
     * 查询订单详情列表
     */
    @ApiOperation("查询订单详情列表")
    @PreAuthorize("@ss.hasPermi('bs:info:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsOrderInfo bsOrderInfo)
    {
        startPage();
        List<BsOrderInfo> list = bsOrderInfoService.selectBsOrderInfoList(bsOrderInfo);
        return getDataTable(list);
    }

    /**
     * 导出订单详情列表
     */
    @ApiOperation("导出订单详情列表")
    @PreAuthorize("@ss.hasPermi('bs:info:export')")
    @Log(title = "订单详情", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsOrderInfo bsOrderInfo)
    {
        List<BsOrderInfo> list = bsOrderInfoService.selectBsOrderInfoList(bsOrderInfo);
        ExcelUtil<BsOrderInfo> util = new ExcelUtil<BsOrderInfo>(BsOrderInfo.class);
        util.exportExcel(response, list, "订单详情数据");
    }

    /**
     * 获取订单详情详细信息
     */
    @ApiOperation("获取订单详情详细信息")
    @PreAuthorize("@ss.hasPermi('bs:info:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(bsOrderInfoService.getById(id));
    }

    /**
     * 新增订单详情
     */
    @ApiOperation("新增订单详情")
    @PreAuthorize("@ss.hasPermi('bs:info:add')")
    @Log(title = "订单详情", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsOrderInfo bsOrderInfo)
    {
        return toAjax(bsOrderInfoService.save(bsOrderInfo));
    }

    /**
     * 修改订单详情
     */
    @ApiOperation("修改订单详情")
    @PreAuthorize("@ss.hasPermi('bs:info:edit')")
    @Log(title = "订单详情", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsOrderInfo bsOrderInfo)
    {
        return toAjax(bsOrderInfoService.updateById(bsOrderInfo));
    }

    /**
     * 删除订单详情
     */
    @ApiOperation("删除订单详情")
    @PreAuthorize("@ss.hasPermi('bs:info:remove')")
    @Log(title = "订单详情", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(bsOrderInfoService.removeByIds(Arrays.asList(ids)));
    }
}
