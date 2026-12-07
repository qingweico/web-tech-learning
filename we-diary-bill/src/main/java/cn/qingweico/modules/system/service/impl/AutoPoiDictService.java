package cn.qingweico.modules.system.service.impl;

import cn.qingweico.common.system.vo.DictModel;
import cn.qingweico.common.util.excel.handler.IExcelDictHandler;
import cn.qingweico.modules.system.service.ISysDictService;
import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Service;

/**
 * 使用系统字典转换 Excel 单元格中的编码与显示文字
 *
 * @author zhouqingwei
 */
@Service
public class AutoPoiDictService implements IExcelDictHandler {

    private final ISysDictService sysDictService;

    public AutoPoiDictService(ISysDictService sysDictService) {
        this.sysDictService = sysDictService;
    }

    @Override
    public String toName(String dict, Object object, String name, Object value) {
        return translate(dict, value, true);
    }

    @Override
    public String toValue(String dict, Object object, String name, Object value) {
        return translate(dict, value, false);
    }

    private String translate(String dict, Object value, boolean fromCode) {
        if (value == null) {
            return null;
        }

        String input = value.toString();
        if (input.isEmpty() || StringUtils.isBlank(dict)) {
            return input;
        }

        for (DictModel item : sysDictService.queryDictItemsByCode(dict)) {
            String source = fromCode ? item.getValue() : item.getText();
            String target = fromCode ? item.getText() : item.getValue();
            if (input.equals(source) && target != null) {
                return target;
            }
        }

        return input;
    }
}
