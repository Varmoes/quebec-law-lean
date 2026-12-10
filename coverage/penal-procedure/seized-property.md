# Seized property and related records

[Coverage home](../README.md)

Both archive editions dated 2024-12-26 contain these twenty-five numbered entries at positions 146–170. All have partial models and their publisher dates agree. Section 118 lists the default recipients in opposite order across the languages before the conditional phrase. Lean follows the explicit French mapping to prosecutor if proceedings are instituted and seizing officer otherwise, consistent with the French sequencing in section 120. Section 141’s final sentence expressly says “seul” in French and lacks that word in English. The French refers to a penalty sought from the defendant while English refers to a penalty imposed on the defendant. The model preserves the explicit French restriction and abstracts the plea trigger pending legal review.

| Provision | Status and modeled scope | Publisher date FR / EN | XML ID FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| C-25.1, s. 118 | Partial Lean model. Eligible confidentiality applicant, competent judge and one clear day’s notice served within fifteen days. | `19990401` / `19990401` | `192987` / `192536` | Verify competent court fallback, recipients, dates and French and English recipient ordering on default. |
| C-25.1, s. 119 | Partial Lean model. Private hearing and necessary safeguards, with judicial examination and evidence powers. | `19990401` / `19990401` | `192988` / `192537` | Verify protective measures and court directions. |
| C-25.1, s. 120 | Partial Lean model. Full protection returns item to objector, no protection returns it to prosecutor or seizing officer, partial protection allows return after excision and delivery to objector. | `19990401` / `19990401` | `192989` / `192538` | Verify discretion, recipients and separation. |
| C-25.1, s. 121 | Partial Lean model. Decision executable after fifteen days or waiver. | `19990401` / `19990401` | `192990` / `192539` | Compute expiry and verify waiver. |
| C-25.1, s. 122 | Partial Lean model. Interested person inspection with judicial authorization and one clear-day notice. Copying requires costs. | `19990401` / `19990401` | `192991` / `192540` | Verify district, recipients and fees. |
| C-25.1, s. 123 | Partial Lean model. Public examination of the five statutory categories after search absent restriction. | `19990401` / `19990401` | `192992` / `192541` | Verify document categories and orders. |
| C-25.1, s. 124 | Partial Lean model. Necessity and public-access balancing, with tailored terms, sealing and review. | `20200713` / `20200713` | `192993` / `192542` | Verify grounds, handling and variation forum. |
| C-25.1, s. 125 | Partial Lean model. Conditional access or temporary or permanent restrictions for life or safety risks, with notice for third-party applicants. | `20200713` / `20200713` | `192994` / `192543` | Evaluate risk, terms and notice. |
| C-25.1, s. 126 | Partial Lean model. Discretionary privacy conditions or temporary prohibition, preserving named actors’ access and ending by admission into evidence. | `20200713` / `20200713` | `192995` / `192544` | Verify interest, protected recipients and conditions. |
| C-25.1, s. 127 | Partial Lean model. Issuing judge or court with prospective jurisdiction, plus minutes-only alternative. | `20200713` / `20200713` | `192996` / `192545` | Verify proceeding and district. |
| C-25.1, s. 128 | Partial Lean model. Sections 124–127 apply to two specified records, with district where statement filed available. | `20200713` / `20200713` | `192997` / `192546` | Determine adaptations and jurisdiction. |
| C-25.1, s. 128.1 | Partial Lean model. Superior Court review in decision district and one clear-day notice to first-instance parties. | `20200713` / `20200713` | `244062` / `244085` | Verify decision type and service. |
| C-25.1, s. 129 | Partial Lean model. Seizing officer initially, clerk on admission into evidence. Custodian must arrange preservation. | `19990401` / `19990401` | `192998` / `192547` | Verify evidence stage and stewardship. |
| C-25.1, s. 130 | Partial Lean model. Judicially authorized sale on specified ground, with notice or judicial waiver for imminent deterioration. | `20160518` / `20160518` | `192999` / `192548` | Verify court terms and proceeds deposit. |
| C-25.1, s. 131 | Partial Lean model. Serious danger allows judicial permission, with separate imminent-danger and reporting rules. | `19990401` / `19990401` | `193000` / `192549` | Verify danger, judicial authorization or emergency follow-up. |
| C-25.1, s. 132 | Partial Lean model. Ninety-day retention limit except prosecution or enumerated grounds. | `19990401` / `19990401` | `193001` / `192550` | Compute expiry and exceptions. |
| C-25.1, s. 133 | Partial Lean model. Initial extension before expiry and at most one year from seizure. Later extension requires specified Superior Court and timely filing. | `20200713` / `20200713` | `193002` / `192551` | Verify calendar, necessity, notice and judicial terms. |
| C-25.1, s. 134 | Partial Lean model. Prompt return on notice, expiry or enforceable return order. | `19990401` / `19990401` | `193003` / `192552` | Verify applicable trigger. |
| C-25.1, s. 135 | Partial Lean model. Otherwise returnable item may be retained for proved possession dispute, or recipient designated if dispute unproved. | `19990401` / `19990401` | `193004` / `192553` | Verify proof, standing and conditions. |
| C-25.1, s. 136 | Partial Lean model. Judicial retention and custody for another proceeding with notice and terms. | `19990401` / `19990401` | `193005` / `192554` | Verify necessity and proposed proceeding. |
| C-25.1, s. 137 | Partial Lean model. Forfeiture on established unlawful possession, otherwise identify proper recipient. Specifies government disposition subject to special rules. | `20060401` / `20060401` | `193006` / `192555` | Verify proof, notice content, title and sale status. |
| C-25.1, s. 138 | Partial Lean model. Judicial return where claimant entitled and justice and statutory retention or forfeiture permit. | `19990401` / `19990401` | `193007` / `192556` | Verify evidence of entitlement and notice. |
| C-25.1, s. 139 | Partial Lean model. Return to entitled person or judicial ministerial transfer if unknown or untraceable. | `20060401` / `20060401` | `193008` / `192557` | Verify recipient and required report. |
| C-25.1, s. 140 | Partial Lean model. Return or forfeiture order executable after thirty days or waiver. | `19990401` / `19990401` | `193009` / `192558` | Verify waiver and compute expiry. |
| C-25.1, s. 141 | Partial Lean model. Rules for district and qualifying pleas, with special judicial authority for ordering return of evidence pending judgment. | `19990401` / `19990401` | `193010` / `192559` | Verify jurisdiction and resolve bilingual omission of ‘only’ and claimed/imposed penalty wording. |

## Sources and checks

- [French publisher archive](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.1#se:118) · [English publisher archive](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.1#se:118) · [Numbered inventory](../../inventory/2026-12-08/c-25.1-articles.csv)
- [Lean model](../../QuebecLaw/PenalProcedure/SeizedProperty.lean) · [Checked examples](../../QuebecLaw/PenalProcedure/SeizedPropertyExamples.lean)
- Legal review pending. Examples check confidentiality notice, partial disclosure, retention deadlines and disposal recipients.
