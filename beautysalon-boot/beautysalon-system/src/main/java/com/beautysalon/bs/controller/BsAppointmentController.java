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
import com.beautysalon.bs.domain.BsAppointment;
import com.beautysalon.bs.service.IBsAppointmentService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 预约Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="预约管理")
@RestController
@RequestMapping("/bs/appointment")
public class BsAppointmentController extends BaseController
{
    @Autowired
    private IBsAppointmentService bsAppointmentService;

    /**
     * 查询预约列表
     */
    @ApiOperation("查询预约列表")
    @PreAuthorize("@ss.hasPermi('bs:appointment:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsAppointment bsAppointment)
    {
        startPage();
        List<BsAppointment> list = bsAppointmentService.selectBsAppointmentList(bsAppointment);
        return getDataTable(list);
    }

    /**
     * 导出预约列表
     */
    @ApiOperation("导出预约列表")
    @PreAuthorize("@ss.hasPermi('bs:appointment:export')")
    @Log(title = "预约", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsAppointment bsAppointment)
    {
        List<BsAppointment> list = bsAppointmentService.selectBsAppointmentList(bsAppointment);
        ExcelUtil<BsAppointment> util = new ExcelUtil<BsAppointment>(BsAppointment.class);
        util.exportExcel(response, list, "预约数据");
    }

    /**
     * 获取预约详细信息
     */
    @ApiOperation("获取预约详细信息")
    @PreAuthorize("@ss.hasPermi('bs:appointment:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(bsAppointmentService.getById(id));
    }

    /**
     * 新增预约
     */
    @ApiOperation("新增预约")
    @PreAuthorize("@ss.hasPermi('bs:appointment:add')")
    @Log(title = "预约", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsAppointment bsAppointment)
    {
        return toAjax(bsAppointmentService.save(bsAppointment));
    }

    /**
     * 修改预约
     */
    @ApiOperation("修改预约")
    @PreAuthorize("@ss.hasPermi('bs:appointment:edit')")
    @Log(title = "预约", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsAppointment bsAppointment)
    {
        return toAjax(bsAppointmentService.updateById(bsAppointment));
    }

    /**
     * 删除预约
     */
    @ApiOperation("删除预约")
    @PreAuthorize("@ss.hasPermi('bs:appointment:remove')")
    @Log(title = "预约", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(bsAppointmentService.removeByIds(Arrays.asList(ids)));
    }
}
