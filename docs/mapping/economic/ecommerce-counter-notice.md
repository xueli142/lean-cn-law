---

## 电子商务法 · 反通知转送、公示与终止措施期限

[《中华人民共和国电子商务法》](https://flk.npc.gov.cn/detail?id=2c909fdd678bf17901678bf8af050b81)（2018-08-31 通过，2019-01-01 施行，`cn_05_052`）第 42 条第 1 款、第 43 条、第 44 条。本模块核对反通知的内容要件、平台转送与告知义务、终止措施期限，并与《民法典》第 1195 条第 1 款、第 1196 条第 2 款和《最高人民法院关于涉网络知识产权侵权纠纷几个法律适用问题的批复》（法释〔2020〕9号）第 3 条作有限对照。模块 `CnLaw.Semantics.Economic.ECommerce.CounterNotice`，命名空间 `CnLaw.Semantics.ECommerce.CounterNotice`。引文与 `CnLawNational/N/Economic/S052.lean` 的逐条原文校验一致。第 42 条第 2、3 款、第 45 条与第 84 条的既有模型见 [平台知识产权措施](platform-ip-measures.md)，本模块不重复。

### 线索、复核与结论范围

全国语义对照线索 `b83c405950a1` 的原标题把“反通知无法转送”和“权利人已起诉但未通知平台”并列为同一空白。已发布的[法学复核意见](https://github.com/lean-cn-law/lean-cn-law/issues/445#issuecomment-7720467756)将两者拆开：

1. **已起诉但未通知平台**：第 43 条以平台是否“收到”投诉或者起诉通知为终止条件。平台未收到通知时，期限届满即应终止，这是条文直接规定的结果；权利人仍可通过诉讼、行为保全等途径主张权利。本模块不把这一情形按规则空白处理，并以 `termination_after_window`、`judicial_termination_after_period` 正面证明“未收到通知即触发终止义务”。
2. **反通知无法转送**：第 43 条以“转送声明到达知识产权权利人”为期限起算点。声明未到达时起算点不出现，条文没有规定平台无法转送时的替代送达方式或期限。这是本模块正面建模、显性证明并登记待复核的程序分支。

[实务复核记录第 544 项](https://github.com/lean-cn-law/lean-cn-law/blob/main/reports/practice-review/records-451-726/README.md#L597)指出，最高法涉网络知识产权侵权批复第 3 条要求声明到达权利人，再看平台是否收到投诉或者起诉通知；已起诉未通知与声明根本未送达不能共用同一起算日。该记录同时提示，个案还需要签收、申请和决定日期等程序时间线。本模块据此把“是否到达”与“是否收到通知”分列为两个独立事实。

### 条文与定理

| 条款 | 核验对象与边界 | 定理 |
| --- | --- | --- |
| 第 42 条第 1 款 | 通知只要求构成侵权的初步证据。民法典第 1195 条第 1 款还要求权利人的真实身份信息。送达信息不是第 42 条第 1 款的明定内容要件。 | `notice_valid_iff`、`civil_notice_valid_iff`、`ecommerce_notice_omits_identity`、`valid_notice_without_service_info` |
| 第 43 条第 1 款 | 反通知只要求不存在侵权行为的初步证据。 | `counter_notice_valid_iff` |
| 第 43 条第 2 款第一句 | 接到具备初步证据的声明后，平台应转送并告知投诉或者起诉途径。义务触发不以实际到达推定已经履行。 | `transfer_duty_iff` |
| 第 43 条第 2 款第二句 | 字面十五日规则：反通知到达、窗口届满、窗口内未收到投诉或者起诉通知时，终止义务成立。未到达、到达日未核实或窗口内收到通知时，终止义务不成立；窗口届满后才收到通知不阻断义务。 | `termination_iff`、`termination_requires_arrival`、`no_arrival_no_termination`、`no_arrival_day_no_termination`、`termination_after_window`、`timely_complaint_blocks_termination`、`late_complaint_does_not_block`、`fifteen_day_window_length` |
| 第 44 条 | 平台应及时公示通知、声明及处理结果。公示能否替代第 43 条的转送到达，条文未明确；公示拟制到达仅作为开放候选读法。 | `publication_termination_requires_publication`、`strict_publication_disagreement` |
| 法释〔2020〕9号第 3 条 | 在依法转送的声明到达权利人后的合理期限内未收到投诉或者起诉通知的，平台应及时终止措施；因公证、认证等权利人无法控制的延迟不计入，期限最长不超过二十个工作日。合理期限末日与上限由外部核定。 | `judicial_termination_requires_arrival`、`judicial_termination_requires_lawful_transfer`、`judicial_termination_requires_working_day_cap`、`judicial_no_arrival_no_termination`、`judicial_cap_without_arrival`、`judicial_termination_after_period`、`judicial_timely_complaint_blocks`、`statute_and_reply_share_arrival_premise` |

**配套规范。** [最高法法释〔2020〕9号](https://www.court.gov.cn/fabu/xiangqing/254921.html)（2020-09-14 施行）第 3 条；[法发〔2020〕32号指导意见](https://www.court.gov.cn/fabu/xiangqing/254931.html)第 4、5、7 条。指导意见第 5 条把权利人的真实身份信息列为通知“一般包括”的内容，第 4 条要求平台规则不得设置不合理条件或障碍，但没有规定反通知无法转送时的替代送达或期限起算。批复第 3 条同样以“依法转送的不存在侵权行为的声明到达知识产权权利人”为期间起算前提，未规定声明根本未送达时的处理。因此，上述配套规范没有填补“未到达”分支。批复第 6 条还规定时际适用：本批复作出时尚未终审的案件适用本批复；已经终审、当事人申请再审或者按照审判监督程序决定再审的案件不适用。具体案件是否落入该时际范围，由适用机关核定，本模型不判断。

### 三种候选读法

同一转送失败案件（声明具备初步证据、已尝试转送但未到达、已公示、期限内未收到投诉或者起诉通知）上：

- **严格文义**：制定法第 43 条第 2 款以到达为十五日起算点，未到达时无终止义务（`strictCandidate`，开放候选）。
- **公示拟制到达**：把第 44 条公示日当作到达日，公示后十五日起算（`publicationCandidate`，开放候选）。
- **批复合理期限**：法释〔2020〕9号第 3 条的合理期限加二十个工作日上限，仍以依法转送和到达为前提（`judicialCandidate`，有权解释）。

严格文义与公示拟制到达在同一案件上结论相反（`strict_publication_disagreement`）；严格文义与批复在“未到达”情形下一致不产生终止义务（`strict_judicial_agree_on_no_arrival`）。因此不存在跨解释的一致结论（`gap_has_no_unanimous_conclusion`），但三种读法都要求反通知具备初步证据（`all_readings_require_counter_notice`）。本模块不把公示拟制到达择一作为现行法结论，也不自行把该空白定性为立法瑕疵；就现有配套规范未填补程序分支而言，登记为待法学复核的 `interpretiveGap` 候选，最终定性由法学复核确定。

### 建模边界

- 不判断初步证据、通知真实性、侵权是否成立、必要措施是否及时合理，也不计算赔偿或罚款。
- 合理期限末日、公证认证等延迟是否属于“权利人无法控制”、二十个工作日上限是否满足，均由外部按批复第 3 条核定；本模块不计算工作日，不把外部核定替换成固定天数。
- 制定法十五日窗口采用到达日为第 0 日、末日为到达日加十五日的闭区间口径。到达日是否计入只影响窗口平移，不影响“未到达则无起算”和“窗口内收到通知即阻断终止义务”两项结论。
- 不处理第 42 条第 2、3 款、第 45 条、第 84 条的连带责任、错误通知赔偿或行政责改；这些由 [平台知识产权措施](platform-ip-measures.md) 另行核验。
- 不把“已起诉未通知平台”当作空白，也不把权利人诉讼中的行为保全等条文外救济写进模型。

专题登记见 [`data/semantic_coverage/ecommerce-counter-notice.json`](../../../data/semantic_coverage/ecommerce-counter-notice.json)。