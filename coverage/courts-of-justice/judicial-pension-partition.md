# Judicial pension partition and assignment

[Recovery register](../recovery.md)

These partial models cover statements, valuation, payment and benefit reductions. They use externally determined actuarial inputs and legal eligibility.

[Lean model](../../QuebecLaw/CourtsOfJustice/JudicialPensionPartition.lean) · [Examples](../../QuebecLaw/CourtsOfJustice/JudicialPensionPartitionExamples.lean) · [French source](https://www.legisquebec.gouv.qc.ca/fr/document/rc/T-16,%20r.%204) · [English source](https://www.legisquebec.gouv.qc.ca/en/document/cr/T-16,%20r.%204)

| Provision | Status and modeled scope | XML effective dates (FR / EN) | XML IDs (FR / EN) | Gaps |
| --- | --- | --- | --- | --- |
| T-16, r. 4, s. 1 | Partial model. Assessment statement application. | `20250117` / `20250117` | `170520` / `170492` | Verify identifying information, civil status, mediation or proceedings, and certified employment evidence. Cross-plan validity is governed by the regulation. |
| T-16, r. 4, s. 1.1 | Partial model. Cohabitation statement application. | `20250117` / `20250117` | `243265` / `243266` | Verify both signatures, civil status and the additional attestations for cohabitation of one to three years. |
| T-16, r. 4, s. 2 | Partial model. Ninety-day statement deadline and presumption. | `20160101` / `20160101` | `170521` / `170493` | Verify contents and information known to Retraite Québec by the statement date. |
| T-16, r. 4, s. 3 | Partial model. Deemed age of deferred pension. | `20120901` / `20120901` | `170522` / `170494` | Determine plan and years of service and apply the deemed cessation at assessment. |
| T-16, r. 4, s. 4 | Partial model. Capital-payment proportion of redeemed service. | `20120901` / `20120901` | `170523` / `170495` | Allocate to the marriage or civil union only to the extent paid within it. |
| T-16, r. 4, s. 5 | Partial model. Transitional service allocation. | `20171207` / `20171207` | `170524` / `170496` | Select the service numerator or the fallback day fraction and verify conditions for this rule. |
| T-16, r. 4, s. 6 | Partial model. Historical s. 232 pension fraction. | `20120901` / `20120901` | `170525` / `170497` | Verify older text and relative periods. |
| T-16, r. 4, s. 7 | Partial model. Value of refunds with interest. | `20171207` / `20171207` | `170526` / `170498` | Apply interest and accrued amounts under the pension plan and distinguish within-union amounts. |
| T-16, r. 4, s. 8 | Partial model. Actuarial weighting and raw partial-indexing interest. | `20120901` / `20120901` | `170527` / `170499` | Apply the distribution-of-benefits method, CIA standards and regulatory adjustment table independently. |
| T-16, r. 4, s. 9 | Partial model. Four indexed pension value components. | `20190918` / `20190918` | `170528` / `170500` | Calculate each under the applicable rate and value each qualifying transfer separately. |
| T-16, r. 4, s. 10 | Partial model. Value of pension in payment or payable on application. | `20120901` / `20120901` | `170529` / `170501` | Supply the actuarial value at assessment. |
| T-16, r. 4, s. 11 | Partial model. Sources of destination definitions. | `20120901` / `20120901` | `170530` / `170502` | Apply the incorporated definitions from R-15.1, r. 6. |
| T-16, r. 4, s. 12 | Partial model. Payment application assessment prerequisite. | `20160101` / `20160101` | `170531` / `170503` | Check identifying information and the set of plans for which a statement was provided. |
| T-16, r. 4, s. 13 | Partial model. Documents supporting payment, including qualifying cohabitation agreements. | `20250117` / `20250117` | `170532` / `170504` | Check all required judgments, certificates, agreements, attestations and the twelve-month rule. |
| T-16, r. 4, s. 14 | Partial model. Sixty-day choice and 120-day transfer deadline. | `20160101` / `20160101` | `170533` / `170505` | Apply the 120-day period following expiry of the choice period. The French fallback text links missing choice and steps with « et », while English uses “or”. Determine default transfer, other payment and seizure separately. |
| T-16, r. 4, s. 15 | Partial model. Transfer destinations by source and death. | `20160101` / `20160101` | `170534` / `170506` | Verify entitlement classification, election and heir status. |
| T-16, r. 4, s. 16 | Partial model. Proportional allocation among value components. | `20120901` / `20120901` | `170535` / `170507` | Use corresponding assessment-date values and total benefits. |
| T-16, r. 4, s. 17 | Partial model. Interest rate and full annual compounding. | `20220608` / `20120901` | `170536` / `170508` | Apply Schedule VII of R-10, supported date calculations and partial-year conventions. |
| T-16, r. 4, s. 18 | Partial model. Refund, transfer and deferred pension reduction. | `20120901` / `20120901` | `170537` / `170509` | Select correct route and dates and compute statutory interest independently. |
| T-16, r. 4, s. 19 | Partial model. Reduction of a pension in payment. | `20120901` / `20120901` | `170538` / `170510` | Determine when the reduction takes effect. |
| T-16, r. 4, s. 20 | Partial model. Component-by-component pension reduction. | `20190918` / `20190918` | `170539` / `170511` | Classify indexation groups and value qualifying transfers separately. |
| T-16, r. 4, s. 21 | Partial model. Early cap and late adjustment. | `20120901` / `20120901` | `170540` / `170512` | Determine actuarial basis, reference age and the statutory month count for the person’s payment timeline. |
| T-16, r. 4, s. 22 | Partial model. Adjustment for pension payable at assessment or subsequent retirement. | `20120901` / `20120901` | `170541` / `170513` | Compute the interval under the applicable pension-in-payment or retirement route. |
| T-16, r. 4, s. 23 | Partial model. Refund after stopping payments for the specified advantage. | `20120901` / `20120901` | `170542` / `170514` | Supply the total with interest, assessed value and the paid-through-assessment amount. |
| T-16, r. 4, s. 24 | Partial model. Death refund reduction. | `20120901` / `20120901` | `170543` / `170515` | Calculate statutory interest excluding any period of pension payment. |
| T-16, r. 4, s. 24.1 | Partial model. Actuarial method and assumptions reused. | `20120901` / `20120901` | `170544` / `170516` | Identify the assumptions actually used for original valuation. |
| T-16, r. 4, s. 25 | Partial model. Replacement of O.C. 460-92. | `20120901` / `20120901` | `170545` / `170517` | Verify temporal applicability of both instruments. |
| T-16, r. 4, s. 26 | Omitted. | `20120901` / `20120901` | `170546` / `170518` | Both archived editions show an omission marker. |
