package com.fenyuan.liquor.modules.erp.stock;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fenyuan.liquor.modules.erp.bill.ErpBill;
import com.fenyuan.liquor.modules.erp.bill.ErpBillMapper;
import com.fenyuan.liquor.modules.erp.common.ErpBillStatus;
import com.fenyuan.liquor.modules.erp.common.ErpStockRules;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 按已过账进销存单据重算库存台账（历史同步补齐用）。
 */
@Service
@RequiredArgsConstructor
public class ErpStockRebuildService {

    private final ErpBillMapper billMapper;
    private final ErpStockPostingService stockPostingService;

    @Transactional(rollbackFor = Exception.class)
    public int rebuildPostedStock() {
        List<ErpBill> bills = billMapper.selectList(new LambdaQueryWrapper<ErpBill>()
                .eq(ErpBill::getStatus, ErpBillStatus.POSTED)
                .in(ErpBill::getBillType, ErpStockRules.QTY_SIGN.keySet())
                .orderByAsc(ErpBill::getBillDate)
                .orderByAsc(ErpBill::getId));
        int n = 0;
        for (ErpBill bill : bills) {
            stockPostingService.repostBill(bill);
            n++;
        }
        return n;
    }
}
