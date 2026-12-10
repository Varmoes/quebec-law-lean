# Contribution transfers, reporting and rounding

R-9, r. 2 archive positions 013–024 cover sections 9–18 with inserts. Both regulation XML editions are dated `20250101`. This batch records nine partial models and three revocations. The archival edition and applicable transitional rules must be independently verified before applying any model. Legal review remains pending.

- [Lean model](../../QuebecLaw/QuebecPensionPlan/Contributions013To024.lean)
- [Checked examples](../../QuebecLaw/QuebecPensionPlan/Contributions013To024Examples.lean)
- [French source](https://www.legisquebec.gouv.qc.ca/fr/document/rc/R-9,%20r.%202)
- [English source](https://www.legisquebec.gouv.qc.ca/en/document/cr/R-9,%20r.%202)

| Provision | Status | XML date-eev (FR / EN) | XML full-id (FR / EN) | Scope | Remaining work |
| --- | --- | --- | --- | --- | --- |
| R-9, r. 2, s. 9 | Partial | `20120901` / `20170412` | `22539` / `22514` | Deduction on a covered transfer uses the destination establishment for the full pay period. `midPeriodTransferDeduction`. | Determine applicable contributions and classified establishments. |
| R-9, r. 2, s. 10 | Partial | `20240101` / `20240101` | `22540` / `22515` | Conditions for taking account of required deductions from the previous employer. `priorEmployerDeductionsMayBeCounted`. | Implement classification under the Act and the separate contribution calculations. |
| R-9, r. 2, s. 11 | Partial | `20200401` / `20200401` | `22541` / `22516` | Prescribed annual return for covered wages subject to payment or deduction. `employerAnnualReturnRequired`. | Verify statutory wage and contribution references and form. |
| R-9, r. 2, s. 11.1 | Partial | `20241201` / `20241201` | `22542` / `22517` | Prescribed return for either covered health remuneration category. `healthRemunerationAnnualReturn`. | Verify exact classification under both Acts and forms. |
| R-9, r. 2, s. 11.2 | Partial | `20120901` / `20120901` | `22543` / `22518` | Applies Title XL of the Taxation regulation with necessary modifications. `returnSubjectToTaxRegulation`. | Implement incorporated requirements and adaptations. |
| R-9, r. 2, s. 12 | Revoked | `20120901` / `20120901` | `22544` / `22519` | Matching disposition marker in both editions. | Recover earlier operative text and verify historical applicability. |
| R-9, r. 2, s. 13 | Partial | `20120901` / `20120901` | `22545` / `22520` | First publication of the specified revised June statistic triggers prompt computation. `maximumEarningsComputationTrigger`. | Confirm the dataset and implement section 40 computation. |
| R-9, r. 2, s. 14 | Partial | `20120901` / `20120901` | `22546` / `22521` | Arithmetic mean of the period's monthly statistics, requiring a nonempty period. `meanMonthlyWages`. | Select statutory observation months and official series. |
| R-9, r. 2, s. 15 | Revoked | `20120901` / `20120901` | `22547` / `22522` | Matching disposition marker in both editions. | Recover earlier operative text and verify historical applicability. |
| R-9, r. 2, s. 16 | Partial | `20120901` / `20120901` | `22548` / `22523` | Half-up rounding of a nonnegative amount in cents. `roundedMoneyAmount`. | Obtain whole and fractional cents from the applicable calculation. |
| R-9, r. 2, s. 17 | Partial | `20120901` / `20120901` | `22549` / `22524` | Fourth-digit rounding for a ratio expressed in thousandths, including carry. `roundedRatioThousandths`. | Compute classified quotient digits from the statutory ratio. |
| R-9, r. 2, s. 18 | Revoked | `20120901` / `20120901` | `22550` / `22525` | Matching disposition marker in both editions. | Recover earlier operative text and verify historical applicability. |
