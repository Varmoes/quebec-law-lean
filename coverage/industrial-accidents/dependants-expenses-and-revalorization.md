# Dependants’ indemnities, expenses and revalorization

[Act respecting industrial accidents and occupational diseases](README.md) · [Coverage home](../README.md)

Sixteen provisions have partial, mechanically checked Lean models. The
examples use the dollar amounts written in the provisions. Applicable
revalorized payment amounts remain a separate verification task. Dates are
publisher metadata from the official bilingual XML export.

| Provision | Modeled scope | Publisher date FR / EN | Remaining work |
|---|---|---|---|
| A-3.001, s. 102 | Monthly amount until majority and a majority-date lump sum for a child studying full time. | `19990401` / `19990401` | Establish the child's status and payment dates and apply section 103 where relevant. |
| A-3.001, s. 103 | Alternative lump sum at majority for a child invalid at death and at majority, depending on entitlement under listed statutes. | `20211013` / `20211013` | Verify continued invalidity and entitlement for the circumstances that caused it. |
| A-3.001, s. 104 | Lump sum for a child of full age below 25 studying full time at death. | `19990401` / `19990401` | Verify age and enrolment dates. |
| A-3.001, s. 105 | Schedule II age-based alternative for an invalid child of full age below 25, with section 104 fallback if invalidity qualifies under a listed statute. | `20211013` / `20211013` | Verify Schedule II amount and application of section 104's education requirement on fallback. |
| A-3.001, s. 106 | Support above one half and no earlier dependant route, with payment indexed to age and gross annual earnings. | `19990401` / `19990401` | Verify support share, income computation and required revalorization. |
| A-3.001, s. 107 | Alternative Schedule II amount for section 106 dependant invalid at death or continuation of section 106 amount when a listed benefit applies. | `20211013` / `20211013` | Verify invalidity, entitlement, age and amount. |
| A-3.001, s. 108 | Two lump-sum tiers for 10%–less than 25% and 25%–50% support, excluding previous dependant routes. | `19990401` / `19990401` | Verify exact fractions and other legal categories. |
| A-3.001, s. 109 | Spouse amount or equal shares among other dependants. | `19990401` / `19990401` | Determine spouse status, recipient count and currency rounding. |
| A-3.001, s. 110 | Individual parent shares, accrual to entitled parent, and succession payment when both are deceased subject to the State exception. | `20220608` / `20220608` | Confirm parental and succession status and treatment when neither parent can receive and at least one is deprived of parental authority. |
| A-3.001, s. 111 | Voucher-based funeral expenditure reimbursement with a cap and authorized transport to the closest Québec funerarium or an approved alternative. | `20090618` / `20090618` | Verify payer, vouchers, habitual residence and destination. |
| A-3.001, s. 112 | Capped industrial-accident clothing indemnity or annual cap for clothing damage from required prosthesis or orthesis. | `20190101` / `20190101` | Verify expense category, instrument and annual aggregation. |
| A-3.001, s. 113 | Repair or replacement indemnity for qualifying unintended work-related damage, another-plan exclusion and category-specific caps. | `20190101` / `20190101` | Verify occurrence, vouchers, instrument and section 198.1 amount. |
| A-3.001, s. 114 | Deductible for accident clothing and dental prosthesis or ocular orthesis claims. | `19990401` / `19990401` | Verify claim classification and interaction with maximum amounts. |
| A-3.001, s. 115 | Voucher-based travel and living expenses for scheduled purposes and physically necessary accompaniment, under published Commission norms. | `20221006` / `20221006` | Link applicable published norms, costs and medical necessity. |
| A-3.001, s. 116 | Continuation of retirement-plan participation for section 93 disability and allocation of contribution shares. | `19990401` / `19990401` | Verify participation, payable contribution and employer share under section 235. |
| A-3.001, s. 117 | Annual revalorization of specified gross annual income bases on the anniversary of inability to perform employment. | `19990401` / `19990401` | Link revalorization formulas and verify the applicable anniversary. |

[Lean model](../../QuebecLaw/IndustrialAccidents/DependantsExpensesAndRevalorization.lean) ·
[Lean examples](../../QuebecLaw/IndustrialAccidents/DependantsExpensesAndRevalorizationExamples.lean)

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:102) ·
[Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:102)
