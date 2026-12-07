package cn.qingweico.modules.bill.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import cn.qingweico.modules.bill.entity.BillRecord;
import cn.qingweico.modules.bill.mapper.BillRecordMapper;
import cn.qingweico.modules.bill.service.IBillRecordService;
import cn.qingweico.modules.bill.entity.BillCategory;
import cn.qingweico.modules.bill.mapper.BillCategoryMapper;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.math.BigDecimal;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/**
 * 账单记录服务实现类
 *
 * @author zhouqingwei
 */
@Slf4j
@Service
public class BillRecordServiceImpl extends ServiceImpl<BillRecordMapper, BillRecord> implements IBillRecordService {

    @Resource
    private BillRecordMapper billRecordMapper;

    @Resource
    private BillCategoryMapper billCategoryMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveRecord(BillRecord record) {
        validateAmount(record.getAmount());
        validateCategory(record.getCategoryId(), record.getBillType());
        return save(record);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateRecord(BillRecord record, String userId) {
        BillRecord existing = baseMapper.selectOne(new LambdaQueryWrapper<BillRecord>()
                .eq(BillRecord::getId, record.getId())
                .eq(BillRecord::getUserId, userId)
                .last("FOR UPDATE"));
        if (existing == null) {
            return false;
        }
        if (record.getAmount() != null) {
            validateAmount(record.getAmount());
        }
        String categoryId = record.getCategoryId() == null ? existing.getCategoryId() : record.getCategoryId();
        Integer type = record.getBillType() == null ? existing.getBillType() : record.getBillType();
        if (!Objects.equals(categoryId, existing.getCategoryId()) || !Objects.equals(type, existing.getBillType())) {
            validateCategory(categoryId, type);
        }
        record.setUserId(null);
        record.setCreatedBy(null);
        record.setCreated(null);
        return updateById(record);
    }

    private void validateAmount(BigDecimal amount) {
        if (amount == null || amount.signum() <= 0 || amount.stripTrailingZeros().scale() > 2) {
            throw new IllegalArgumentException("账单金额必须大于零且最多保留两位小数");
        }
    }

    private void validateCategory(String categoryId, Integer type) {
        if (categoryId == null || categoryId.isBlank() || type == null) {
            throw new IllegalArgumentException("请选择账单类型和分类");
        }
        BillCategory category = billCategoryMapper.selectOne(new LambdaQueryWrapper<BillCategory>()
                .eq(BillCategory::getId, categoryId).last("FOR UPDATE"));
        if (category == null || !Objects.equals(category.getCategoryType(), type)) {
            throw new IllegalArgumentException("账单分类不存在或与收支类型不匹配");
        }
    }

    @Override
    public List<Map<String, Object>> getStatisticsByDays(String userId, Integer days) {
        return billRecordMapper.selectStatisticsByDays(userId, days);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByCategory(String userId, Integer billType, String startDate, String endDate) {
        Date start = null;
        Date end = null;
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            if (startDate != null && !startDate.isEmpty()) {
                start = sdf.parse(startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                end = sdf.parse(endDate);
                // 设置为当天的23:59:59
                end.setTime(end.getTime() + 24 * 60 * 60 * 1000 - 1);
            }
        } catch (ParseException e) {
            log.error("日期解析失败", e);
        }
        return billRecordMapper.selectStatisticsByCategory(userId, billType, start, end);
    }

    @Override
    public BigDecimal getTodayIncome(String userId) {
        BigDecimal result = billRecordMapper.selectTodayIncome(userId);
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    public BigDecimal getTodayExpense(String userId) {
        BigDecimal result = billRecordMapper.selectTodayExpense(userId);
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    public BigDecimal getTotalIncome(String userId) {
        BigDecimal result = billRecordMapper.selectTotalIncome(userId);
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    public BigDecimal getTotalExpense(String userId) {
        BigDecimal result = billRecordMapper.selectTotalExpense(userId);
        return result != null ? result : BigDecimal.ZERO;
    }

    @Override
    public List<Map<String, Object>> getIncomeAnalysis(String userId) {
        return billRecordMapper.selectIncomeAnalysis(userId);
    }

    @Override
    public List<Map<String, Object>> getExpenseAnalysis(String userId) {
        return billRecordMapper.selectExpenseAnalysis(userId);
    }

    @Override
    public List<BillRecord> getRecentIncomeRecords(String userId, Integer limit) {
        return billRecordMapper.selectRecentIncomeRecords(userId, limit);
    }

    @Override
    public List<BillRecord> getRecentExpenseRecords(String userId, Integer limit) {
        return billRecordMapper.selectRecentExpenseRecords(userId, limit);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByPayment(String userId, Integer billType, String startDate, String endDate) {
        Date start = null;
        Date end = null;
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        try {
            if (startDate != null && !startDate.isEmpty()) {
                start = sdf.parse(startDate);
            }
            if (endDate != null && !endDate.isEmpty()) {
                end = sdf.parse(endDate);
                // 设置为当天的23:59:59
                end.setTime(end.getTime() + 24 * 60 * 60 * 1000 - 1);
            }
        } catch (ParseException e) {
            log.error("日期解析失败", e);
        }
        return billRecordMapper.selectStatisticsByPayment(userId, billType, start, end);
    }
}


