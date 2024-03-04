package com.beautysalon.bs.controller;

import com.baomidou.mybatisplus.core.toolkit.Wrappers;
import com.beautysalon.bs.domain.BsSchedule;
import com.beautysalon.bs.service.IBsScheduleService;
import com.beautysalon.common.annotation.Log;
import com.beautysalon.common.core.controller.BaseController;
import com.beautysalon.common.core.domain.AjaxResult;
import com.beautysalon.common.core.page.TableDataInfo;
import com.beautysalon.common.enums.BusinessType;
import com.beautysalon.common.exception.ServiceException;
import com.beautysalon.common.utils.poi.ExcelUtil;
import io.swagger.annotations.Api;
import io.swagger.annotations.ApiOperation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.Arrays;
import java.util.List;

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
        BsSchedule schedule = bsScheduleService.getOne(Wrappers.<BsSchedule>lambdaQuery()
                .eq(BsSchedule::getProjectId, bsSchedule.getProjectId())
                .eq(BsSchedule::getWorkDate, bsSchedule.getWorkDate())
                .eq(BsSchedule::getStartTime, bsSchedule.getStartTime())
                .eq(BsSchedule::getEndTime, bsSchedule.getEndTime()));
        if (schedule != null) {
            throw new ServiceException("该时间段已排过班");
        }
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
