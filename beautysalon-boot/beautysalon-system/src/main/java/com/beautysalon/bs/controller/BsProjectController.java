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
import com.beautysalon.bs.domain.BsProject;
import com.beautysalon.bs.service.IBsProjectService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 项目Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="项目管理")
@RestController
@RequestMapping("/bs/project")
public class BsProjectController extends BaseController
{
    @Autowired
    private IBsProjectService bsProjectService;

    /**
     * 查询项目列表
     */
    @ApiOperation("查询项目列表")
    @PreAuthorize("@ss.hasPermi('bs:project:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsProject bsProject)
    {
        startPage();
        List<BsProject> list = bsProjectService.selectBsProjectList(bsProject);
        return getDataTable(list);
    }

    /**
     * 导出项目列表
     */
    @ApiOperation("导出项目列表")
    @PreAuthorize("@ss.hasPermi('bs:project:export')")
    @Log(title = "项目", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsProject bsProject)
    {
        List<BsProject> list = bsProjectService.selectBsProjectList(bsProject);
        ExcelUtil<BsProject> util = new ExcelUtil<BsProject>(BsProject.class);
        util.exportExcel(response, list, "项目数据");
    }

    /**
     * 获取项目详细信息
     */
    @ApiOperation("获取项目详细信息")
    @PreAuthorize("@ss.hasPermi('bs:project:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(bsProjectService.getById(id));
    }

    /**
     * 新增项目
     */
    @ApiOperation("新增项目")
    @PreAuthorize("@ss.hasPermi('bs:project:add')")
    @Log(title = "项目", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsProject bsProject)
    {
        return toAjax(bsProjectService.save(bsProject));
    }

    /**
     * 修改项目
     */
    @ApiOperation("修改项目")
    @PreAuthorize("@ss.hasPermi('bs:project:edit')")
    @Log(title = "项目", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsProject bsProject)
    {
        return toAjax(bsProjectService.updateById(bsProject));
    }

    /**
     * 删除项目
     */
    @ApiOperation("删除项目")
    @PreAuthorize("@ss.hasPermi('bs:project:remove')")
    @Log(title = "项目", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(bsProjectService.removeByIds(Arrays.asList(ids)));
    }
}
