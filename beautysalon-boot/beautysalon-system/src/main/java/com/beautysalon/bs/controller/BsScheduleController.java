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
import com.beautysalon.bs.domain.BsSchedule;
import com.beautysalon.bs.service.IBsScheduleService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 排班Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="排班管理")
@RestController
@RequestMapping("/bs/schedule")
public class BsScheduleController extends BaseController
{
    @Autowired
    private IBsScheduleService bsScheduleService;

    /**
     * 查询排班列表
     */
    @ApiOperation("查询排班列表")
    @PreAuthorize("@ss.hasPermi('bs:schedule:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsSchedule bsSchedule)
    {
        startPage();
        List<BsSchedule> list = bsScheduleService.selectBsScheduleList(bsSchedule);
        return getDataTable(list);
    }

    /**
     * 导出排班列表
     */
    @ApiOperation("导出排班列表")
    @PreAuthorize("@ss.hasPermi('bs:schedule:export')")
    @Log(title = "排班", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsSchedule bsSchedule)
    {
        List<BsSchedule> list = bsScheduleService.selectBsScheduleList(bsSchedule);
        ExcelUtil<BsSchedule> util = new ExcelUtil<BsSchedule>(BsSchedule.class);
        util.exportExcel(response, list, "排班数据");
    }

    /**
     * 获取排班详细信息
     */
    @ApiOperation("获取排班详细信息")
    @PreAuthorize("@ss.hasPermi('bs:schedule:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(bsScheduleService.getById(id));
    }

    /**
     * 新增排班
     */
    @ApiOperation("新增排班")
    @PreAuthorize("@ss.hasPermi('bs:schedule:add')")
    @Log(title = "排班", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsSchedule bsSchedule)
    {
        return toAjax(bsScheduleService.save(bsSchedule));
    }

    /**
     * 修改排班
     */
    @ApiOperation("修改排班")
    @PreAuthorize("@ss.hasPermi('bs:schedule:edit')")
    @Log(title = "排班", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsSchedule bsSchedule)
    {
        return toAjax(bsScheduleService.updateById(bsSchedule));
    }

    /**
     * 删除排班
     */
    @ApiOperation("删除排班")
    @PreAuthorize("@ss.hasPermi('bs:schedule:remove')")
    @Log(title = "排班", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(bsScheduleService.removeByIds(Arrays.asList(ids)));
    }
}
