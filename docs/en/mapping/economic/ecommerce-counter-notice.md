---

## E-commerce Law: counter-notice transfer, publication and the termination deadline

[PRC E-Commerce Law](https://flk.npc.gov.cn/detail?id=2c909fdd678bf17901678bf8af050b81) (adopted 2018-08-31, effective 2019-01-01, `cn_05_052`), Articles 42(1), 43 and 44. This module checks the content of the counter-notice, the platform's transfer and notice duties, and the deadline for terminating measures. It also makes a limited comparison with Civil Code Articles 1195(1) and 1196(2) and Article 3 of the [Supreme People's Court reply on several legal-application issues in online intellectual-property infringement disputes](https://www.court.gov.cn/fabu/xiangqing/254921.html) (Fa Shi [2020] No. 9). Module `CnLaw.Semantics.Economic.ECommerce.CounterNotice`, namespace `CnLaw.Semantics.ECommerce.CounterNotice`. Quotations match the article-by-article text verification in `CnLawNational/N/Economic/S052.lean`. The existing models for Articles 42(2), 42(3), 45 and 84 are in [Platform IP measures](platform-ip-measures.md); this module does not duplicate them.

### Clue, review and scope of the conclusion

National semantic-screening clue `b83c405950a1` originally merged two scenarios. The published [legal-review opinion](https://github.com/lean-cn-law/lean-cn-law/issues/445#issuecomment-7720467756) separates them:

1. **The rights holder has sued but has not notified the platform.** Article 43 makes the platform's *receipt* of a complaint or suit notice the condition for terminating measures. If the platform receives no notice, termination is required once the period expires. That is a direct statutory result; the rights holder can still pursue litigation and interim relief. This module does not treat that scenario as a gap and proves the termination duty with `termination_after_window` and `judicial_termination_after_period`.
2. **The counter-notice cannot be transferred.** Article 43 starts the period when the counter-notice *reaches* the rights holder. If it never arrives, the start point never occurs, and neither the statute nor the reply provides a substitute service method or deadline. This module models that branch and proves it explicitly as a candidate for review.

[Practice-review record 544](https://github.com/lean-cn-law/lean-cn-law/blob/main/reports/practice-review/records-451-726/README.md#L597) observes that the Supreme People's Court reply requires the counter-notice to reach the rights holder before asking whether the platform received a complaint or suit notice, and that a suit without notice and a counter-notice that never arrived cannot share one start date. The record also notes that the individual case needs a procedural timeline. This module therefore keeps "whether the counter-notice arrived" and "whether the platform received a complaint or suit notice" as separate facts.

### Articles and theorems

| Provision | Test and limits | Theorems |
| --- | --- | --- |
| Article 42(1) | A notice requires only preliminary evidence of infringement. Civil Code Article 1195(1) additionally requires the rights holder's real identity information. Service information is not an express content requirement of Article 42(1). | `notice_valid_iff`, `civil_notice_valid_iff`, `ecommerce_notice_omits_identity`, `valid_notice_without_service_info` |
| Article 43(1) | A counter-notice requires only preliminary evidence of non-infringement. | `counter_notice_valid_iff` |
| Article 43(2), first sentence | On receiving a statement with preliminary evidence, the platform must transfer it and inform the rights holder of complaint and litigation routes. The trigger of the duty does not presuppose actual arrival. | `transfer_duty_iff` |
| Article 43(2), second sentence | Literal fifteen-day rule: the termination duty arises when the counter-notice arrived, the window expired and no complaint or suit notice was received within the window. No arrival, an unverified arrival day, or a timely notice blocks the duty; a notice received after the window does not. | `termination_iff`, `termination_requires_arrival`, `no_arrival_no_termination`, `no_arrival_day_no_termination`, `termination_after_window`, `timely_complaint_blocks_termination`, `late_complaint_does_not_block`, `fifteen_day_window_length` |
| Article 44 | The platform must promptly publish notices, statements and outcomes. Whether publication can replace Article 43 arrival is not stated; deemed arrival by publication is only an open candidate reading. | `publication_termination_requires_publication`, `strict_publication_disagreement` |
| Fa Shi [2020] No. 9, Article 3 | If no complaint or suit notice is received within a reasonable period after a lawfully transferred statement reaches the rights holder, the platform must terminate the measures. Delays beyond the rights holder's control, such as notarisation or authentication, are excluded, and the period may not exceed 20 working days. The end date and the cap are external findings. | `judicial_termination_requires_arrival`, `judicial_termination_requires_lawful_transfer`, `judicial_termination_requires_working_day_cap`, `judicial_no_arrival_no_termination`, `judicial_cap_without_arrival`, `judicial_termination_after_period`, `judicial_timely_complaint_blocks`, `statute_and_reply_share_arrival_premise` |

**Companion norms.** [SPC Fa Shi [2020] No. 9](https://www.court.gov.cn/fabu/xiangqing/254921.html) (effective 2020-09-14), Article 3; [SPC Fa Fa [2020] No. 32 guidance](https://www.court.gov.cn/fabu/xiangqing/254931.html), Articles 4, 5 and 7. Article 5 of the guidance lists the rights holder's real identity information as a matter that a notice "generally includes"; Article 4 says platform rules must not impose unreasonable conditions or obstacles. Neither provision supplies a substitute service method or a period start when the counter-notice cannot be transferred. Article 3 of the reply likewise starts the reasonable period only after a lawfully transferred statement *reaches* the rights holder and does not address a statement that never arrives. The companion norms therefore do not fill the non-arrival branch.

### Three candidate readings

On the same failed-transfer case (statement with preliminary evidence, transfer attempted but not arrived, publication made, no complaint or suit notice within the period):

- **Literal statute**: Article 43(2) starts the fifteen days on arrival; without arrival there is no termination duty (`strictCandidate`, open candidate).
- **Deemed arrival by publication**: Article 44 publication is treated as arrival, and the fifteen days run from publication (`publicationCandidate`, open candidate).
- **Reasonable period under the reply**: the reasonable period plus the 20-working-day cap under Fa Shi [2020] No. 9 Article 3, still premised on lawful transfer and arrival (`judicialCandidate`, authoritative interpretation).

The literal statute and deemed arrival by publication disagree on the same case (`strict_publication_disagreement`); the literal statute and the reply agree that no termination duty arises without arrival (`strict_judicial_agree_on_no_arrival`). There is therefore no cross-interpretation unanimous conclusion (`gap_has_no_unanimous_conclusion`), while all three readings require a counter-notice with preliminary evidence (`all_readings_require_counter_notice`). The module does not choose deemed arrival by publication as the current-law conclusion, nor does it classify the gap as a legislative defect on its own. Insofar as the existing companion norms leave a procedural branch unfilled, it is registered as an `interpretiveGap` candidate for legal review; the final classification remains with that review.

### Modelling boundaries

- The module does not determine preliminary evidence, notice truthfulness, infringement, whether measures were timely and reasonable, or damages and fines.
- The end of the reasonable period, whether a notarisation or authentication delay was beyond the rights holder's control, and whether the 20-working-day cap is satisfied are external findings under Article 3 of the reply. The module does not compute working days or replace those findings with a fixed number.
- The statutory fifteen-day window treats the arrival day as day 0 and the last day as arrival day plus fifteen, in a closed interval. Whether the arrival day is counted only shifts the window; it does not affect "no arrival, no start" or "a timely notice blocks the termination duty".
- The module does not cover joint liability, wrongful-notice damages or administrative correction under Articles 42(2), 42(3), 45 and 84; those are in [Platform IP measures](platform-ip-measures.md).
- The module does not treat "sued without notifying the platform" as a gap, and does not write extra-statutory remedies such as interim relief into the model.

Topic registration: [`data/semantic_coverage/ecommerce-counter-notice.json`](../../../../data/semantic_coverage/ecommerce-counter-notice.json).