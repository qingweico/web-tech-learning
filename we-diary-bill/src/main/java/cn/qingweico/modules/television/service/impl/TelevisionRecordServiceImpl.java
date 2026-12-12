package cn.qingweico.modules.television.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import cn.qingweico.modules.television.entity.TelevisionRecord;
import cn.qingweico.modules.television.entity.TelevisionRecordTag;
import cn.qingweico.modules.television.mapper.TelevisionRecordMapper;
import cn.qingweico.modules.television.mapper.TelevisionRecordTagMapper;
import cn.qingweico.modules.television.service.ITelevisionRecordService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import javax.annotation.Resource;
import java.util.Date;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 追剧记录服务实现类
 *
 * @author zhouqingwei
 */
@Slf4j
@Service
public class TelevisionRecordServiceImpl extends ServiceImpl<TelevisionRecordMapper, TelevisionRecord> implements ITelevisionRecordService {

    @Resource
    private TelevisionRecordTagMapper recordTagMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveRecord(TelevisionRecord record) {
        validateWatchDates(record.getStartTime(), record.getEndTime());
        boolean success = this.save(record);
        if (success && record.getTagIds() != null && !record.getTagIds().isEmpty()) {
            // 保存标签关联
            saveRecordTags(record.getId(), record.getTagIds(), record.getCreatedBy());
        }
        return success;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean updateRecord(TelevisionRecord record) {
        TelevisionRecord existing = baseMapper.selectOne(new LambdaQueryWrapper<TelevisionRecord>()
                .eq(TelevisionRecord::getId, record.getId())
                .eq(TelevisionRecord::getCreatedBy, record.getLastUpdBy())
                .last("FOR UPDATE"));
        if (existing == null) {
            return false;
        }
        boolean startTimeProvided = record.isStartTimeProvided();
        boolean endTimeProvided = record.isEndTimeProvided();
        Date startTime = startTimeProvided ? record.getStartTime() : existing.getStartTime();
        Date endTime = endTimeProvided ? record.getEndTime() : existing.getEndTime();
        validateWatchDates(startTime, endTime);
        record.setWatchStatus(resolveWatchStatus(startTime, endTime));

        LambdaUpdateWrapper<TelevisionRecord> updateWrapper = new LambdaUpdateWrapper<TelevisionRecord>()
                .eq(TelevisionRecord::getId, record.getId())
                .eq(TelevisionRecord::getCreatedBy, record.getLastUpdBy())
                .set(startTimeProvided && startTime == null, TelevisionRecord::getStartTime, null)
                .set(endTimeProvided && endTime == null, TelevisionRecord::getEndTime, null);
        record.setCreatedBy(null);
        record.setCreated(null);
        boolean updated = update(record, updateWrapper);
        if (updated && record.getTagIds() != null) {
            recordTagMapper.delete(new LambdaQueryWrapper<TelevisionRecordTag>()
                    .eq(TelevisionRecordTag::getRecordId, record.getId()));
            saveRecordTags(record.getId(), record.getTagIds(), record.getLastUpdBy());
        }
        return updated;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean deleteRecords(List<String> ids, String userId) {
        List<String> selectedIds = ids.stream().distinct().sorted().collect(Collectors.toList());
        if (selectedIds.isEmpty() || selectedIds.stream().anyMatch(String::isBlank)) {
            return false;
        }
        List<TelevisionRecord> records = baseMapper.selectList(new LambdaQueryWrapper<TelevisionRecord>()
                .in(TelevisionRecord::getId, selectedIds)
                .eq(TelevisionRecord::getCreatedBy, userId)
                .orderByAsc(TelevisionRecord::getId)
                .last("FOR UPDATE"));
        if (records.size() != selectedIds.size()) {
            return false;
        }
        recordTagMapper.delete(new LambdaQueryWrapper<TelevisionRecordTag>()
                .in(TelevisionRecordTag::getRecordId, selectedIds));
        if (baseMapper.deleteBatchIds(selectedIds) != selectedIds.size()) {
            throw new IllegalStateException("追剧记录已变更，请刷新后重试");
        }
        return true;
    }

    private int resolveWatchStatus(Date startTime, Date endTime) {
        if (startTime == null) {
            return 0;
        }
        return endTime == null ? 1 : 2;
    }

    private void validateWatchDates(Date start, Date end) {
        if (start != null && end != null && end.before(start)) {
            throw new IllegalArgumentException("结束时间不能早于开始时间");
        }
    }

    /**
     * 保存追剧记录标签关联
     */
    private void saveRecordTags(String recordId, List<String> tagIds, String userId) {
        Date now = new Date();
        for (String tagId : tagIds) {
            TelevisionRecordTag recordTag = new TelevisionRecordTag();
            recordTag.setRecordId(recordId);
            recordTag.setTagId(tagId);
            recordTag.setCreated(now);
            recordTag.setLastUpd(now);
            recordTag.setCreatedBy(userId);
            recordTag.setLastUpdBy(userId);
            recordTagMapper.insert(recordTag);
        }
    }

    @Override
    public List<Map<String, Object>> getTop10ByRating(String userId) {
        return baseMapper.selectTop10ByRating(userId);
    }

    @Override
    public List<Map<String, Object>> getWatchStatusStatistics(String userId) {
        return baseMapper.selectWatchStatusStatistics(userId);
    }

    @Override
    public List<Map<String, Object>> getTop10ByWatchDuration(String userId) {
        return baseMapper.selectTop10ByWatchDuration(userId);
    }

    @Override
    public List<Map<String, Object>> getTop10CategoryStatistics(String userId) {
        return baseMapper.selectTop10CategoryStatistics(userId);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByYear(String userId, Integer year) {
        return baseMapper.selectStatisticsByYear(userId, year);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByQuarter(String userId, Integer year, Integer quarter) {
        return baseMapper.selectStatisticsByQuarter(userId, year, quarter);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByMonth(String userId, Integer year, Integer month) {
        return baseMapper.selectStatisticsByMonth(userId, year, month);
    }

    @Override
    public List<Map<String, Object>> getStatisticsByWeek(String userId, Integer year, Integer week) {
        return baseMapper.selectStatisticsByWeek(userId, year, week);
    }
}







