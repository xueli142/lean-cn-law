import CnLaw.Kernel.Interpretation
import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国电子商务法》第四十二条至第四十四条：反通知转送与终止措施期限

2018-08-31 通过，2019-01-01 施行。本模块核验第 42 条第 1 款、第 43 条、第 44 条，并与
《民法典》第 1195 条第 1 款、第 1196 条第 2 款及《最高人民法院关于涉网络知识产权侵权纠纷
几个法律适用问题的批复》（法释〔2020〕9号）第 3 条作有限对照。全国语义对照线索
`b83c405950a1` 的已发布复核意见（Issue #445 第 57 项评论）与实务复核记录（第 544 项）
把原线索拆成两种情形：

1. 权利人已经起诉但未将起诉情况通知平台：第 43 条以平台是否“收到”投诉或者起诉通知为
   终止条件，未收到时期限届满即应终止，属于条文直接结果，不按规则空白处理；
2. 反通知无法转送权利人：第 43 条以“转送声明到达知识产权权利人”为期限起算点，
   声明未到达时起算点不出现，条文及法释〔2020〕9号第 3 条均没有规定平台无法转送时的
   替代送达方式或期限，这是本模块正面建模并显性证明的程序分支。

法释〔2020〕9号第 3 条把第 43 条的十五日细化为“合理期限”，并规定因办理公证、认证手续等
权利人无法控制的特殊情况导致的延迟不计入该期限，但最长不超过二十个工作日。该批复仍以
“依法转送的不存在侵权行为的声明到达知识产权权利人”为期间起算前提。因此，批复没有填补
“声明根本未到达”的分支；本模块同时证明制定法字面规则与批复在“未到达”情形下均不产生
终止义务，属于跨法源稳健的空白候选，最终定性交由法学复核。

最高人民法院《关于审理涉电子商务平台知识产权民事案件的指导意见》（法发〔2020〕32号）
第 5 条把权利人的真实身份信息列为通知“一般包括”的内容，第 4 条要求平台规则不得设置
不合理条件或障碍，但均未规定反通知无法转送时的替代送达或期限起算。

建模边界：不判断初步证据、通知真实性、侵权是否成立、必要措施是否及时合理，也不计算
赔偿或工作日；合理期限末日与二十个工作日上限由外部按批复第 3 条及剔除规则核定。制定法
十五日窗口采用到达日为第 0 日、末日为到达日加十五日的闭区间口径；到达日是否计入只影响
窗口平移，不影响“未到达则无起算”与“期限内收到通知即阻断终止义务”两项结论。
-/

namespace CnLaw.Semantics.ECommerce.CounterNotice

open CnLaw CnLaw.Organization CnLaw.Interpretation

/-! ## 一、法源 -/

/-- 第 42 条第 1 款：通知须包括构成侵权的初步证据；未要求权利人真实身份信息或联系方式。 -/
@[legal_source] def art42p1 : LawSource.SourceText where
  provision := ⟨.registered "cn_05_052", "2019-01-01", .ordinary 42, "1"⟩
  quotation := "知识产权权利人认为其知识产权受到侵害的，有权通知电子商务平台经营者采取删除、屏蔽、断开链接、终止交易和服务等必要措施。通知应当包括构成侵权的初步证据。"

/-- 第 43 条第 1 款：反通知须包括不存在侵权行为的初步证据；未要求平台内经营者真实身份信息。 -/
@[legal_source] def art43p1 : LawSource.SourceText where
  provision := ⟨.registered "cn_05_052", "2019-01-01", .ordinary 43, "1"⟩
  quotation := "平台内经营者接到转送的通知后，可以向电子商务平台经营者提交不存在侵权行为的声明。声明应当包括不存在侵权行为的初步证据。"

/-- 第 43 条第 2 款：转送义务、告知义务与十五日终止措施义务。 -/
@[legal_source] def art43p2 : LawSource.SourceText where
  provision := ⟨.registered "cn_05_052", "2019-01-01", .ordinary 43, "2"⟩
  quotation := "电子商务平台经营者接到声明后，应当将该声明转送发出通知的知识产权权利人，并告知其可以向有关主管部门投诉或者向人民法院起诉。电子商务平台经营者在转送声明到达知识产权权利人后十五日内，未收到权利人已经投诉或者起诉通知的，应当及时终止所采取的措施。"

/-- 第 44 条：平台应及时公示通知、声明及处理结果。 -/
@[legal_source] def art44 : LawSource.SourceText where
  provision := ⟨.registered "cn_05_052", "2019-01-01", .ordinary 44, "1"⟩
  quotation := "电子商务平台经营者应当及时公示收到的本法第四十二条、第四十三条规定的通知、声明及处理结果。"

/-- 《民法典》第 1195 条第 1 款：通知须同时包括初步证据与权利人真实身份信息。 -/
@[legal_source] def civil1195p1 : LawSource.SourceText where
  provision := ⟨.registered "cn_03_001", "2021-01-01", .ordinary 1195, "1"⟩
  quotation := "网络用户利用网络服务实施侵权行为的，权利人有权通知网络服务提供者采取删除、屏蔽、断开链接等必要措施。通知应当包括构成侵权的初步证据及权利人的真实身份信息。"

/-- 《民法典》第 1196 条第 2 款：转送声明到达后的合理期限与终止措施义务。 -/
@[legal_source] def civil1196p2 : LawSource.SourceText where
  provision := ⟨.registered "cn_03_001", "2021-01-01", .ordinary 1196, "2"⟩
  quotation := "网络服务提供者接到声明后，应当将该声明转送发出通知的权利人，并告知其可以向有关部门投诉或者向人民法院提起诉讼。网络服务提供者在转送声明到达权利人后的合理期限内，未收到权利人已经投诉或者提起诉讼通知的，应当及时终止所采取的措施。"

/-- 法释〔2020〕9号第 3 条：合理期限、权利人无法控制的延迟剔除与二十个工作日上限。 -/
@[legal_source] def spc2020ReplyArt3 : LawSource.SourceText where
  provision :=
    ⟨.pending "spc-2020-9" "最高人民法院关于涉网络知识产权侵权纠纷几个法律适用问题的批复",
      "2020-09-14", .ordinary 3, "1"⟩
  quotation := "在依法转送的不存在侵权行为的声明到达知识产权权利人后的合理期限内，网络服务提供者、电子商务平台经营者未收到权利人已经投诉或者提起诉讼通知的，应当及时终止所采取的删除、屏蔽、断开链接等下架措施。因办理公证、认证手续等权利人无法控制的特殊情况导致的延迟，不计入上述期限，但该期限最长不超过20个工作日。"

/-! ## 二、通知与反通知的内容要件 -/

/-- 通知的外部核定事实。`serviceInfo` 是转送能否实际到达的送达信息，不是第 42 条第 1 款
明定的通知内容要件，单独记录。 -/
@[legal_model] structure Notice where
  /-- 通知已包括构成侵权的初步证据。 -/
  preliminaryEvidence : FactStatus
  /-- 通知已包括权利人的真实身份信息；第 42 条第 1 款未要求，民法典第 1195 条要求。 -/
  rightsHolderIdentity : FactStatus
  /-- 存在可用于把反通知转送给权利人的送达信息。 -/
  serviceInfo : FactStatus

/-- 第 42 条第 1 款的通知内容要求：只要求初步证据。 -/
@[legal_model] def noticeValid : LegalModel (Notice → FactStatus) :=
  ⟨{ source := art42p1
     methods := [.literal]
     conclusion := "第42条第1款只要求通知包括构成侵权的初步证据；未要求权利人的真实身份信息或送达信息。"
     scopeNote := "仅核通知内容要件，不判断通知真实性、侵权是否成立或平台是否应采取必要措施。"
     externalFacts := ["初步证据是否具备、通知是否实际发出。"] },
   fun n => n.preliminaryEvidence⟩

/-- 《民法典》第 1195 条第 1 款的通知内容要求：初步证据与真实身份信息。 -/
@[legal_model] def civilNoticeValid : LegalModel (Notice → FactStatus) :=
  ⟨{ source := civil1195p1
     methods := [.literal, .systematic]
     conclusion := "民法典第1195条第1款要求通知同时包括构成侵权的初步证据与权利人的真实身份信息。"
     scopeNote := "仅作跨法内容对照；民法典与电子商务法的适用关系及特别法优先另核。"
     externalFacts := ["初步证据与权利人真实身份信息是否分别具备。"] },
   fun n => n.preliminaryEvidence.and n.rightsHolderIdentity⟩

/-- 反通知流程的外部核定事实；日期为自然日序号，未核实用 `none`。 -/
@[legal_model] structure Flow where
  /-- 平台内经营者提交的声明具备第43条第1款的初步证据。 -/
  counterNoticeEvidence : FactStatus
  /-- 声明已依法转送（第43条第2款第一句与法释〔2020〕9号第3条的前提）。 -/
  transferredLawfully : FactStatus
  /-- 存在可用于转送反通知的送达信息。 -/
  transferPossible : FactStatus
  /-- 平台已尝试转送反通知。 -/
  transferAttempted : FactStatus
  /-- 反通知已到达知识产权权利人。 -/
  arrived : FactStatus
  /-- 反通知到达日；未核实为 `none`。 -/
  arrivalDay : Option Nat
  /-- 平台已按第44条公示反通知。 -/
  published : FactStatus
  /-- 公示日；未核实为 `none`。 -/
  publicationDay : Option Nat
  /-- 平台尝试转送反通知之日；未核实为 `none`。 -/
  transferDay : Option Nat
  /-- 按法释〔2020〕9号第3条核定的合理期限末日；未核定为 `none`。 -/
  reasonablePeriodEnd : Option Nat
  /-- 该合理期限不超过二十个工作日。 -/
  workingDayCapSatisfied : FactStatus
  /-- 平台收到权利人投诉或者起诉通知之日；未收到为 `none`。 -/
  complaintOrSuitNoticeDay : Option Nat
  /-- 观察日。 -/
  checkDay : Nat

/-- 第 43 条第 1 款：反通知须包括不存在侵权行为的初步证据。 -/
@[legal_model] def counterNoticeValid : LegalModel (Flow → FactStatus) :=
  ⟨{ source := art43p1
     methods := [.literal]
     conclusion := "第43条第1款只要求声明包括不存在侵权行为的初步证据。"
     scopeNote := "仅核声明内容要件，不判断声明真实性或是否存在侵权行为。"
     externalFacts := ["初步证据是否具备、声明是否实际提交。"] },
   fun f => f.counterNoticeEvidence⟩

/-- 第 43 条第 2 款第一句：接到声明后应转送并告知。 -/
@[legal_model] def transferDuty : LegalModel (Flow → FactStatus) :=
  ⟨{ source := art43p2
     methods := [.literal]
     conclusion := "接到具备初步证据的声明后，平台应将该声明转送权利人并告知投诉或者起诉途径；转送是否实际到达另由到达事实核定。"
     scopeNote := "只核转送义务的触发，不以到达推定平台已经履行，也不评价转送方式是否合理。"
     externalFacts := ["声明是否具备初步证据、平台是否实际转送。"] },
   fun f => f.counterNoticeEvidence⟩

/-! ## 三、制定法十五日窗口与终止义务 -/

/-- 十五日为第 43 条第 2 款明定的固定日数；本模块不把它折算成月或年。 -/
@[legal_auxiliary "第43条第2款明定的十五日固定窗口末日算术"]
def windowEnd (d : Nat) : Nat := d + 15

/-- 到达日 d 的十五日窗口：到达日为第 0 日，末日为 `d + 15`，闭区间。 -/
@[legal_auxiliary "十五日窗口的闭区间判定，不承载法律解释"]
def withinWindow (d c : Nat) : Prop := d ≤ c ∧ c ≤ windowEnd d

/-- 第 43 条第 2 款第二句的字面终止义务：反通知到达、窗口届满、窗口内未收到投诉或者起诉通知。 -/
@[legal_model] def terminationObligation (f : Flow) : Prop :=
  f.counterNoticeEvidence = .established ∧
  f.arrived = .established ∧
  ∃ d, f.arrivalDay = some d ∧ windowEnd d < f.checkDay ∧
    ¬ ∃ c, f.complaintOrSuitNoticeDay = some c ∧ withinWindow d c

/-- 第 43 条第 2 款第二句的字面规则。 -/
@[legal_model] def terminationDuty : LegalModel (Flow → Prop) :=
  ⟨{ source := art43p2
     methods := [.literal]
     conclusion := "反通知到达权利人后十五日内未收到投诉或者起诉通知的，平台应及时终止所采取的措施；未到达时该款不设终止时点。"
     scopeNote := "仅按到达事实与窗口算术核验终止义务；不判断平台是否已经终止、终止是否及时或有无其他法定退出路径。"
     externalFacts := ["反通知是否具备初步证据、是否到达、到达日、投诉或者起诉通知是否收到及其日期。"] },
   fun f => terminationObligation f⟩

/-- 公示拟制到达的候选读法：把第 44 条公示日当作到达日。 -/
@[legal_model] def publicationObligation (f : Flow) : Prop :=
  f.counterNoticeEvidence = .established ∧
  f.published = .established ∧
  ∃ d, f.publicationDay = some d ∧ windowEnd d < f.checkDay ∧
    ¬ ∃ c, f.complaintOrSuitNoticeDay = some c ∧ withinWindow d c

/-- 第 44 条公示作为拟制到达的候选解释。 -/
@[legal_model] def publicationTermination : LegalModel (Flow → Prop) :=
  ⟨{ source := art43p2
     supporting := [⟨art44, .relatedProvision, "第44条要求公示通知、声明及处理结果；公示能否替代第43条的转送到达，条文未明确。"⟩]
     methods := [.literal, .systematic]
     conclusion := "候选读法：以第44条公示作为拟制到达，公示后十五日起算终止义务。"
     scopeNote := "未见有权解释确认公示可替代到达；仅用于形式化比较，非现行法结论。"
     assumptions := ["公示可使权利人知悉，且公示与转送到达在规范上可等同。"]
     externalFacts := ["公示日、公示是否实际可被权利人知悉。"] },
   fun f => publicationObligation f⟩

/-! ## 四、法释〔2020〕9号第3条的合理期限与终止义务 -/

/-- 法释〔2020〕9号第3条的终止义务：依法转送、到达、合理期限届满、上限满足且期限内未收到
投诉或者起诉通知。合理期限末日已按批复的剔除规则核定，二十个工作日上限单独校验。 -/
@[legal_model] def judicialObligation (f : Flow) : Prop :=
  f.counterNoticeEvidence = .established ∧
  f.transferredLawfully = .established ∧
  f.arrived = .established ∧
  f.workingDayCapSatisfied = .established ∧
  ∃ e, f.reasonablePeriodEnd = some e ∧ e < f.checkDay ∧
    ¬ ∃ c, f.complaintOrSuitNoticeDay = some c ∧ c ≤ e

/-- 法释〔2020〕9号第3条的终止规则。 -/
@[legal_model] def judicialTermination : LegalModel (Flow → Prop) :=
  ⟨{ source := spc2020ReplyArt3
     supporting :=
       [⟨art43p2, .relatedProvision, "批复第3条细化的对象是电子商务法第43条的转送与终止措施规则。"⟩]
     methods := [.literal, .systematic]
     conclusion := "在依法转送的反通知到达权利人后的合理期限内未收到投诉或者起诉通知的，平台应及时终止措施；合理期限最长不超过二十个工作日，权利人无法控制的公证、认证等延迟不计入。"
     scopeNote := "合理期限末日与二十个工作日上限由外部按批复第3条及剔除规则核定；本模型不计算工作日，也不判断哪些延迟属于权利人无法控制。"
     assumptions := ["合理期限末日已由外部核定。", "二十个工作日上限已满足。"]
     externalFacts := ["是否依法转送、是否到达、合理期限末日、上限是否满足、投诉或者起诉通知是否收到及其日期。"] },
   fun f => judicialObligation f⟩

/-! ## 五、制定法字面规则的性质 -/

/-- 第 42 条第 1 款只要求初步证据。 -/
theorem notice_valid_iff (n : Notice) :
    noticeValid.expected n = .established ↔ n.preliminaryEvidence = .established :=
  Iff.rfl

/-- 民法典第 1195 条第 1 款同时要求初步证据与真实身份信息。 -/
theorem civil_notice_valid_iff (n : Notice) :
    civilNoticeValid.expected n = .established ↔
      n.preliminaryEvidence = .established ∧ n.rightsHolderIdentity = .established := by
  simp [civilNoticeValid, FactStatus.and_eq_established_iff]

/-- 同一通知在电子商务法下有效而在民法典下无效：两部法的最低内容要件不同。 -/
theorem ecommerce_notice_omits_identity (n : Notice)
    (h : n.preliminaryEvidence = .established) :
    noticeValid.expected {n with rightsHolderIdentity := .negated} = .established ∧
    civilNoticeValid.expected {n with rightsHolderIdentity := .negated} = .negated := by
  constructor
  · simpa [noticeValid] using h
  · change n.preliminaryEvidence.and .negated = .negated
    rw [h]
    rfl

/-- 送达信息不是第 42 条第 1 款的通知内容要件：改变送达信息不改变通知是否有效。 -/
theorem valid_notice_without_service_info (n : Notice)
    (h : noticeValid.expected n = .established) :
    noticeValid.expected {n with serviceInfo := .negated} = .established := by
  simpa [noticeValid] using h

/-- 第 43 条第 1 款只要求反通知的初步证据。 -/
theorem counter_notice_valid_iff (f : Flow) :
    counterNoticeValid.expected f = .established ↔ f.counterNoticeEvidence = .established :=
  Iff.rfl

/-- 第 43 条第 2 款第一句的转送义务由具备初步证据的反通知触发。 -/
theorem transfer_duty_iff (f : Flow) :
    transferDuty.expected f = .established ↔ f.counterNoticeEvidence = .established :=
  Iff.rfl

/-- 字面终止规则即 `terminationObligation`。 -/
theorem termination_iff (f : Flow) :
    terminationDuty.expected f ↔ terminationObligation f :=
  Iff.rfl

/-- 终止义务要求反通知已经到达权利人。 -/
theorem termination_requires_arrival (f : Flow) :
    terminationDuty.expected f → f.arrived = .established := by
  intro h
  exact h.2.1

/-- 核心空白：反通知未到达时，第 43 条第 2 款不产生终止义务。 -/
theorem no_arrival_no_termination (f : Flow) (h : f.arrived = .negated) :
    ¬ terminationDuty.expected f := by
  intro ht
  have hArr := termination_requires_arrival f ht
  rw [h] at hArr
  cases hArr

/-- 反通知已到达但到达日未核实时，十五日窗口同样无法起算。 -/
theorem no_arrival_day_no_termination (f : Flow) (h : f.arrivalDay = none) :
    ¬ terminationDuty.expected f := by
  change ¬ terminationObligation f
  rintro ⟨_, _, d, hd, _, _⟩
  rw [h] at hd
  cases hd

/-- 到达、窗口届满且窗口内未收到投诉或者起诉通知时，终止义务成立。 -/
theorem termination_after_window (f : Flow) (d : Nat)
    (hEv : f.counterNoticeEvidence = .established)
    (hArr : f.arrived = .established)
    (hDay : f.arrivalDay = some d)
    (hCheck : windowEnd d < f.checkDay)
    (hNo : f.complaintOrSuitNoticeDay = none) :
    terminationDuty.expected f := by
  change terminationObligation f
  refine ⟨hEv, hArr, d, hDay, hCheck, ?_⟩
  rintro ⟨c, hc, _⟩
  rw [hNo] at hc
  cases hc

/-- 窗口内收到投诉或者起诉通知时，终止义务被阻断。 -/
theorem timely_complaint_blocks_termination (f : Flow) (d c : Nat)
    (hDay : f.arrivalDay = some d)
    (hComplaint : f.complaintOrSuitNoticeDay = some c)
    (hWithin : withinWindow d c) :
    ¬ terminationDuty.expected f := by
  change ¬ terminationObligation f
  rintro ⟨_, _, d', hDay', _, hNo⟩
  have hd : d' = d := by
    have h : some d' = some d := hDay'.symm.trans hDay
    exact Option.some.inj h
  subst d'
  exact hNo ⟨c, hComplaint, hWithin⟩

/-- 窗口届满之后才收到投诉或者起诉通知，不阻断已经成立的终止义务。 -/
theorem late_complaint_does_not_block (f : Flow) (d c : Nat)
    (hEv : f.counterNoticeEvidence = .established)
    (hArr : f.arrived = .established)
    (hDay : f.arrivalDay = some d)
    (hComplaint : f.complaintOrSuitNoticeDay = some c)
    (hLate : windowEnd d < c)
    (hCheck : windowEnd d < f.checkDay) :
    terminationDuty.expected f := by
  change terminationObligation f
  refine ⟨hEv, hArr, d, hDay, hCheck, ?_⟩
  rintro ⟨c', hc', hwin⟩
  have hc : c' = c := by
    have h : some c' = some c := hc'.symm.trans hComplaint
    exact Option.some.inj h
  subst c'
  have hle : c ≤ windowEnd d := hwin.2
  omega

/-- 十五日窗口的净长度为十五日。 -/
@[legal_auxiliary "十五日窗口净长度的纯算术性质"]
theorem fifteen_day_window_length (d : Nat) : windowEnd d - d = 15 := by
  unfold windowEnd
  omega

/-- 公示读法要求已经公示。 -/
theorem publication_termination_requires_publication (f : Flow) :
    publicationTermination.expected f → f.published = .established := by
  intro h
  exact h.2.1

/-! ## 六、法释〔2020〕9号第3条规则的性质 -/

/-- 批复第3条的终止义务要求反通知已经到达权利人。 -/
theorem judicial_termination_requires_arrival (f : Flow) :
    judicialTermination.expected f → f.arrived = .established := by
  intro h
  rcases h with ⟨_, _, hArr, _, _, _, _, _⟩
  exact hArr

/-- 批复第3条的终止义务要求依法转送。 -/
theorem judicial_termination_requires_lawful_transfer (f : Flow) :
    judicialTermination.expected f → f.transferredLawfully = .established := by
  intro h
  rcases h with ⟨_, hLaw, _, _, _, _, _, _⟩
  exact hLaw

/-- 批复第3条的终止义务要求二十个工作日上限已经满足。 -/
theorem judicial_termination_requires_working_day_cap (f : Flow) :
    judicialTermination.expected f → f.workingDayCapSatisfied = .established := by
  intro h
  rcases h with ⟨_, _, _, hCap, _, _, _, _⟩
  exact hCap

/-- 核心空白的跨法源稳健性：声明未到达时，批复第3条同样不产生终止义务。 -/
theorem judicial_no_arrival_no_termination (f : Flow) (h : f.arrived = .negated) :
    ¬ judicialTermination.expected f := by
  intro ht
  have hArr := judicial_termination_requires_arrival f ht
  rw [h] at hArr
  cases hArr

/-- 二十个工作日上限本身不能替代到达要件：上限满足而声明未到达时仍无终止义务。 -/
theorem judicial_cap_without_arrival (f : Flow)
    (hArr : f.arrived = .negated) (_hCap : f.workingDayCapSatisfied = .established) :
    ¬ judicialTermination.expected f :=
  judicial_no_arrival_no_termination f hArr

/-- 合理期限届满且期限内未收到投诉或者起诉通知时，批复第3条的终止义务成立。 -/
theorem judicial_termination_after_period (f : Flow) (e : Nat)
    (hEv : f.counterNoticeEvidence = .established)
    (hLaw : f.transferredLawfully = .established)
    (hArr : f.arrived = .established)
    (hCap : f.workingDayCapSatisfied = .established)
    (hEnd : f.reasonablePeriodEnd = some e)
    (hCheck : e < f.checkDay)
    (hNo : f.complaintOrSuitNoticeDay = none) :
    judicialTermination.expected f := by
  change judicialObligation f
  refine ⟨hEv, hLaw, hArr, hCap, e, hEnd, hCheck, ?_⟩
  rintro ⟨c, hc, _⟩
  rw [hNo] at hc
  cases hc

/-- 合理期限内收到投诉或者起诉通知时，批复第3条的终止义务被阻断。 -/
theorem judicial_timely_complaint_blocks (f : Flow) (e c : Nat)
    (hEnd : f.reasonablePeriodEnd = some e)
    (hComplaint : f.complaintOrSuitNoticeDay = some c)
    (hWithin : c ≤ e) :
    ¬ judicialTermination.expected f := by
  change ¬ judicialObligation f
  rintro ⟨_, _, _, _, e', hEnd', _, hNo⟩
  have he : e' = e := by
    have h : some e' = some e := hEnd'.symm.trans hEnd
    exact Option.some.inj h
  subst e'
  exact hNo ⟨c, hComplaint, hWithin⟩

/-- 制定法字面规则与批复第3条都以到达为终止义务的前提。 -/
theorem statute_and_reply_share_arrival_premise (f : Flow) :
    (terminationDuty.expected f → f.arrived = .established) ∧
    (judicialTermination.expected f → f.arrived = .established) :=
  ⟨termination_requires_arrival f, judicial_termination_requires_arrival f⟩

/-! ## 七、候选解释与分歧 -/

/-- 争议适用域：反通知没有到达权利人，转送失败。 -/
@[legal_model] def gapDomain (f : Flow) : Prop := f.arrived = .negated

/-- 候选读法一（制定法严格文义）：只有到达后才起算十五日，未到达时无终止义务。 -/
@[legal_model] def strictCandidate : Interpretation.Candidate Flow :=
  { id := "ecommerce-43-literal-arrival"
    provisionId := "cn_05_052:43"
    methods := [.literal]
    basis :=
      { kind := .statutoryText
        sourceTitle := "《电子商务法》第43条第2款"
        effectiveDate := some 20190101
        scopeNote := "以转送声明到达权利人为十五日起算点；未到达时条文未设终止时点。法释〔2020〕9号第3条另行细化合理期限。" }
    status := .admissibleOpen
    applies := gapDomain
    holds := fun f => terminationDuty.expected f }

/-- 候选读法二（公示拟制到达）：以第44条公示日作为到达日。 -/
@[legal_model] def publicationCandidate : Interpretation.Candidate Flow :=
  { id := "ecommerce-43-publication-deemed-arrival"
    provisionId := "cn_05_052:43"
    methods := [.literal, .systematic]
    basis :=
      { kind := .doctrinalOpinion
        sourceTitle := "第44条公示作为拟制到达的候选解释"
        effectiveDate := some 20190101
        scopeNote := "未见有权解释确认公示可替代第43条的到达；仅用于形式化比较。" }
    status := .admissibleOpen
    applies := gapDomain
    holds := fun f => publicationTermination.expected f }

/-- 候选读法三（法释〔2020〕9号第3条）：合理期限加二十个工作日上限，仍以到达为前提。 -/
@[legal_model] def judicialCandidate : Interpretation.Candidate Flow :=
  { id := "ecommerce-43-judicial-reasonable-period"
    provisionId := "spc-2020-9:3"
    methods := [.literal, .systematic]
    basis :=
      { kind := .judicialInterpretation
        sourceTitle := "最高人民法院关于涉网络知识产权侵权纠纷几个法律适用问题的批复（法释〔2020〕9号）第3条"
        documentNumber := "法释〔2020〕9号"
        effectiveDate := some 20200914
        scopeNote := "适用于涉网络知识产权侵权纠纷；仍以依法转送声明到达权利人为期间起算前提，未规定无法转送时的替代送达或期限。" }
    status := .activeAuthoritative
    applies := gapDomain
    holds := fun f => judicialTermination.expected f }

/-- 三种候选读法并列表述；不把公示拟制到达择一作为现行法结论。 -/
@[legal_model] def candidates : List (Interpretation.Candidate Flow) :=
  [strictCandidate, publicationCandidate, judicialCandidate]

/-- 候选读法与辅助法源的绑定说明；自身不构成法学定性。 -/
@[legal_model] def interpretationBinding :
    LegalModel (Flow → List (Interpretation.Candidate Flow)) :=
  ⟨{ source := art43p2
     methods := [.literal, .systematic]
     supporting :=
       [⟨art44, .relatedProvision, "第44条要求公示通知、声明及处理结果；公示能否替代到达未明确。"⟩,
        ⟨spc2020ReplyArt3, .authoritativeInterpretation, "批复第3条以依法转送声明到达为合理期限起算前提，并设二十个工作日上限；未规定无法转送时的替代送达。"⟩,
        ⟨civil1196p2, .relatedProvision, "民法典第1196条第2款以合理期限替代固定十五日，可作跨法对照。"⟩]
     conclusion := "反通知未到达权利人时，制定法第43条与法释〔2020〕9号第3条均未规定期限起算点；严格文义、公示拟制到达与批复合理期限三种候选读法对终止义务给出不同结论。"
     scopeNote := "仅登记候选解释与分歧，不构成法学定性；不据此认定立法瑕疵。"
     assumptions := ["公示是否等于到达、平台规则能否补充均无有权解释确认。", "合理期限末日与二十个工作日上限由外部按批复第3条核定。"]
     externalFacts := ["声明是否具备初步证据、是否依法转送、是否到达、到达日、公示日、合理期限末日、上限是否满足、投诉或者起诉通知日。"] },
   fun _ => candidates⟩

/-- 合成分歧见证：反通知已尝试转送、未到达、已公示、期限内未收到投诉或者起诉通知。 -/
@[legal_auxiliary "合成分歧见证，仅用于回归"]
def gapCase : Flow :=
  { counterNoticeEvidence := .established
    transferredLawfully := .established
    transferPossible := .negated
    transferAttempted := .established
    arrived := .negated
    arrivalDay := none
    published := .established
    publicationDay := some 100
    transferDay := some 100
    reasonablePeriodEnd := some 115
    workingDayCapSatisfied := .established
    complaintOrSuitNoticeDay := none
    checkDay := 200 }

theorem gapCase_publication : publicationTermination.expected gapCase := by
  change publicationObligation gapCase
  refine ⟨rfl, rfl, 100, rfl, by decide, ?_⟩
  rintro ⟨c, hc, _⟩
  rw [show gapCase.complaintOrSuitNoticeDay = none by rfl] at hc
  cases hc

/-- 严格文义与公示拟制到达在同一转送失败案件上结论相反。 -/
theorem strict_publication_disagreement :
    Interpretation.DisagreeOn gapDomain strictCandidate.holds publicationCandidate.holds := by
  refine ⟨gapCase, rfl, Or.inr ⟨?_, ?_⟩⟩
  · exact gapCase_publication
  · exact no_arrival_no_termination gapCase rfl

/-- 制定法严格文义与批复第3条在“未到达”情形下一致不产生终止义务。 -/
theorem strict_judicial_agree_on_no_arrival (f : Flow) (h : f.arrived = .negated) :
    ¬ strictCandidate.holds f ∧ ¬ judicialCandidate.holds f := by
  constructor
  · exact no_arrival_no_termination f h
  · exact judicial_no_arrival_no_termination f h

/-- 三种候选读法都属于现行可接受规则集：批复为有权解释，另两种为开放候选。 -/
theorem candidates_current :
    ∀ cand ∈ candidates, cand.isCurrent = true := by
  intro cand hmem
  simp [candidates] at hmem
  rcases hmem with rfl | rfl | rfl <;> rfl

/-- 转送失败案件不存在跨解释的一致结论。 -/
theorem gap_has_no_unanimous_conclusion :
    ¬ Interpretation.ConclusionAt candidates 20240101 gapCase
        (terminationDuty.expected gapCase) := by
  intro h
  have hPubElig : publicationCandidate.eligibleAt 20240101 gapCase := by
    refine ⟨rfl, ?_, rfl⟩
    decide
  have hPub := h.2 publicationCandidate (by simp [candidates]) hPubElig
  have hOut : terminationDuty.expected gapCase := hPub.mp gapCase_publication
  exact no_arrival_no_termination gapCase rfl hOut

/-- 三种读法都要求反通知具备初步证据：终止路径不能绕过反通知要件。 -/
theorem all_readings_require_counter_notice (f : Flow)
    (h : terminationDuty.expected f ∨ publicationTermination.expected f ∨
      judicialTermination.expected f) :
    f.counterNoticeEvidence = .established := by
  rcases h with h | h | h
  · exact h.1
  · exact h.1
  · exact h.1

end CnLaw.Semantics.ECommerce.CounterNotice