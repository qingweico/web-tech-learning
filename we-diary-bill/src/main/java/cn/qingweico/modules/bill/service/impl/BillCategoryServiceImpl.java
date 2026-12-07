package cn.qingweico.modules.bill.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import cn.qingweico.modules.bill.entity.BillCategory;
import cn.qingweico.modules.bill.mapper.BillCategoryMapper;
import cn.qingweico.modules.bill.service.IBillCategoryService;
import cn.qingweico.modules.bill.entity.BillRecord;
import cn.qingweico.modules.bill.mapper.BillRecordMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.List;
import java.util.Objects;

/**
 * 账单分类服务实现类
 *
 * @author zhouqingwei
 */
@Slf4j
@Service
public class BillCategoryServiceImpl extends ServiceImpl<BillCategoryMapper, BillCategory> implements IBillCategoryService {

    @Resource
    private BillCategoryMapper billCategoryMapper;

    @Override
    public List<BillCategory> getCategoriesByType(Integer categoryType) {
        return billCategoryMapper.selectByType(categoryType);
    }

    @Resource
    private BillRecordMapper billRecordMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteCategories(List<String> ids) {
        List<String> categoryIds = ids.stream().distinct().sorted().toList();
        List<BillCategory> categories = baseMapper.selectList(new LambdaQueryWrapper<BillCategory>()
                .in(BillCategory::getId, categoryIds)
                .orderByAsc(BillCategory::getId)
                .last("FOR UPDATE"));
        if (categories.size() != categoryIds.size()) {
            return false;
        }
        if (billRecordMapper.selectCount(new LambdaQueryWrapper<BillRecord>()
                .in(BillRecord::getCategoryId, categoryIds)) > 0) {
            throw new IllegalArgumentException("所选分类已有账单使用，无法删除");
        }
        if (baseMapper.deleteBatchIds(categoryIds) != categoryIds.size()) {
            throw new IllegalStateException("分类已变更，请刷新后重试");
        }
        return true;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateCategory(BillCategory category) {
        BillCategory existing = baseMapper.selectOne(new LambdaQueryWrapper<BillCategory>()
                .eq(BillCategory::getId, category.getId()).last("FOR UPDATE"));
        if (existing == null) {
            return false;
        }
        if (category.getCategoryType() != null
                && !Objects.equals(existing.getCategoryType(), category.getCategoryType())
                && billRecordMapper.selectCount(new LambdaQueryWrapper<BillRecord>()
                .eq(BillRecord::getCategoryId, category.getId())) > 0) {
            throw new IllegalArgumentException("分类已有账单使用，无法修改收支类型");
        }
        category.setCreatedBy(null);
        category.setCreated(null);
        return updateById(category);
    }
}


