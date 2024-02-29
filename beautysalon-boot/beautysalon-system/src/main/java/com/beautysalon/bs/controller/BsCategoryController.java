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
import com.beautysalon.bs.domain.BsCategory;
import com.beautysalon.bs.service.IBsCategoryService;
import com.beautysalon.common.utils.poi.ExcelUtil;
import com.beautysalon.common.core.page.TableDataInfo;

/**
 * 分类Controller
 *
 * @author ruoyi
 * @date 2024-02-29
 */
@Api(tags="分类管理")
@RestController
@RequestMapping("/bs/category")
public class BsCategoryController extends BaseController
{
    @Autowired
    private IBsCategoryService bsCategoryService;

    /**
     * 查询分类列表
     */
    @ApiOperation("查询分类列表")
    @PreAuthorize("@ss.hasPermi('bs:category:list')")
    @GetMapping("/list")
    public TableDataInfo list(BsCategory bsCategory)
    {
        startPage();
        List<BsCategory> list = bsCategoryService.selectBsCategoryList(bsCategory);
        return getDataTable(list);
    }

    /**
     * 导出分类列表
     */
    @ApiOperation("导出分类列表")
    @PreAuthorize("@ss.hasPermi('bs:category:export')")
    @Log(title = "分类", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, BsCategory bsCategory)
    {
        List<BsCategory> list = bsCategoryService.selectBsCategoryList(bsCategory);
        ExcelUtil<BsCategory> util = new ExcelUtil<BsCategory>(BsCategory.class);
        util.exportExcel(response, list, "分类数据");
    }

    /**
     * 获取分类详细信息
     */
    @ApiOperation("获取分类详细信息")
    @PreAuthorize("@ss.hasPermi('bs:category:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") String id)
    {
        return success(bsCategoryService.getById(id));
    }

    /**
     * 新增分类
     */
    @ApiOperation("新增分类")
    @PreAuthorize("@ss.hasPermi('bs:category:add')")
    @Log(title = "分类", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody BsCategory bsCategory)
    {
        return toAjax(bsCategoryService.save(bsCategory));
    }

    /**
     * 修改分类
     */
    @ApiOperation("修改分类")
    @PreAuthorize("@ss.hasPermi('bs:category:edit')")
    @Log(title = "分类", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody BsCategory bsCategory)
    {
        return toAjax(bsCategoryService.updateById(bsCategory));
    }

    /**
     * 删除分类
     */
    @ApiOperation("删除分类")
    @PreAuthorize("@ss.hasPermi('bs:category:remove')")
    @Log(title = "分类", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable String[] ids)
    {
        return toAjax(bsCategoryService.removeByIds(Arrays.asList(ids)));
    }
}
