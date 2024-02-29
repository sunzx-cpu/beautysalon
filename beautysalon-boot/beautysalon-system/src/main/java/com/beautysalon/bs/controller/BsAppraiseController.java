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
import com.beautysalon.bs.domain.BsAppraise;
import com.beautysalon.bs.service.IBsAppraiseService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 评价Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="评价管理")
@RestController
@RequestMapping("/bs/appraise")
public class BsAppraiseController extends BaseController
{
    @Autowired
    private IBsAppraiseService bsAppraiseService;

    /**
     * 查询评价列表
     */
    @ApiOperation("查询评价列表")
    @PreAuthorize("@ss.hasPermi('bs:appraise:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsAppraise bsAppraise)
    {
        startPage();
        List<BsAppraise> list = bsAppraiseService.selectBsAppraiseList(bsAppraise);
        return getDataTable(list);
    }

    /**
     * 导出评价列表
     */
    @ApiOperation("导出评价列表")
    @PreAuthorize("@ss.hasPermi('bs:appraise:export')")
    @Log(title = "评价", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsAppraise bsAppraise)
    {
        List<BsAppraise> list = bsAppraiseService.selectBsAppraiseList(bsAppraise);
        ExcelUtil<BsAppraise> util = new ExcelUtil<BsAppraise>(BsAppraise.class);
        util.exportExcel(response, list, "评价数据");
    }

    /**
     * 获取评价详细信息
     */
    @ApiOperation("获取评价详细信息")
    @PreAuthorize("@ss.hasPermi('bs:appraise:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(bsAppraiseService.getById(id));
    }

    /**
     * 新增评价
     */
    @ApiOperation("新增评价")
    @PreAuthorize("@ss.hasPermi('bs:appraise:add')")
    @Log(title = "评价", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsAppraise bsAppraise)
    {
        return toAjax(bsAppraiseService.save(bsAppraise));
    }

    /**
     * 修改评价
     */
    @ApiOperation("修改评价")
    @PreAuthorize("@ss.hasPermi('bs:appraise:edit')")
    @Log(title = "评价", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsAppraise bsAppraise)
    {
        return toAjax(bsAppraiseService.updateById(bsAppraise));
    }

    /**
     * 删除评价
     */
    @ApiOperation("删除评价")
    @PreAuthorize("@ss.hasPermi('bs:appraise:remove')")
    @Log(title = "评价", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(bsAppraiseService.removeByIds(Arrays.asList(ids)));
    }
}
