# Income replacement and death benefits

[Recovery register](../recovery.md)

This page covers numbered archive positions 55–81, sections 40–62. Both XML editions are dated April 2, 2026. Twenty-six provisions have partial models and section 43 is repealed. For financial equations, all monetary quantities share a common unit.

| Provision | Status and scope | Publisher dates FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| A-25, s. 40 | Partial Lean model. Ordinary percentage reductions at ages 65–67. `ordinaryAgeReductionPercent`. | `20220701` / `20220701` | `187569` / `187223` (`se:40`) | Resolve 64-plus accident timing, the prescribed age-68 formula and the more favorable age-67 override. |
| A-25, s. 41 | Partial Lean model. Baseline exclusion for unemployed victims age 65 or older. `olderUnemployedExclusion`. | `19990401` / `19990401` | `187570` / `187224` (`se:41`) | Apply section 42 separately. |
| A-25, s. 42 | Partial Lean model. First 180 days of entitlement despite section 41. `olderVictimInitialEntitlement`. | `20000101` / `20000101` | `187571` / `187225` (`se:42`) | Verify duration, non-cumulation, higher amount and day 181 transition. |
| A-25, s. 42.1 | Partial Lean model. Gross basis alternatives for section 42 cases. `initialCompensationBasis`. | `19991022` / `19990701` | `187572` / `187226` (`se:42_1`) | Compute amounts under applicable rules. Publisher dates differ. |
| A-25, s. 43 | Repealed in both archived editions. | `20220701` / `20220701` | `187573` / `187227` (`se:43`) | Retrieve earlier text if required. |
| A-25, s. 44 | Partial Lean model. Exclusion for regular pre-existing total employment inability. `preExistingInabilityExclusion`. | `19990401` / `19990401` | `187574` / `187228` (`se:44`) | Assess incapacity and cause. |
| A-25, s. 45 | Partial Lean model. Day 181 employment assessment and historical reference date. `day181EmploymentDetermination`. | `19990401` / `19990401` | `187575` / `187229` (`se:45`) | Apply preference for full-time over part-time. |
| A-25, s. 46 | Partial Lean model. Later employment determination authority. `laterEmploymentDetermination`. | `19990401` / `19990401` | `187576` / `187230` (`se:46`) | Identify employment under sections 14, 16, 17 or 45 and statutory anniversary. |
| A-25, s. 47 | Partial Lean model. Employment determination for covered students from scheduled study end. `studentEmploymentDetermination`. | `19990401` / `19990401` | `187577` / `187231` (`se:47`) | Verify income comparator and relevant provision. |
| A-25, s. 48 | Partial Lean model. Determination factors and available employment. `employmentSelectionCriteria`. | `19990401` / `19990401` | `187578` / `187232` (`se:48`) | Verify regulation and priority for full-time work. |
| A-25, s. 49 | Partial Lean model. Enumerated cessation grounds. `cessationGround`. | `19990401` / `19990401` | `187579` / `187233` (`se:49`) | Verify thresholds and apply continuation exceptions. |
| A-25, s. 49.1 | Partial Lean model. Continuation after qualifying examination until decision. `paymentContinuesUntilDecision`. | `19990401` / `19990401` | `187580` / `187234` (`se:49_1`) | Verify indemnity source and examination and decision dates. |
| A-25, s. 50 | Partial Lean model. Eligibility and duration of continuation after recovery with accident-related job loss. `employmentLossContinuation` and `employmentLossContinuationDuration`. | `20000101` / `20000101` | `187581` / `187235` (`se:50`) | Compute calendar anniversaries and the delayed start if examination determines loss. |
| A-25, s. 51 | Partial Lean model. Ninety percent annual net income formula. `baseIndemnityRatio`. | `20220701` / `20220701` | `187582` / `187236` (`se:51`) | Apply statutory minimum and exceptions. Use common units without a rounding assumption. |
| A-25, s. 52 | Partial Lean model. Capped gross annual employment income less deductions. `netIncomeCalculation`. | `20060101` / `20060101` | `187583` / `187237` (`se:52`) | Compute prescribed deductions under January 1 enactment versions. |
| A-25, s. 53 | Partial Lean model. Accident-date dependants for deductions. `dependantCountDate`. | `19990401` / `19990401` | `187584` / `187238` (`se:53`) | Verify legal dependant status. |
| A-25, s. 54 | Partial Lean model. 1989 base and arithmetic ratio and $500 rounding for later years. `maximumInsurableEarnings`. | `19990401` / `19990401` | `187585` / `187239` (`se:54`) | Verify Statistics Canada observations and the applicable adjustment if the underlying method changes. |
| A-25, s. 55 | Partial Lean model. Difference after one-year continuation. `reducedEmploymentIndemnity`. | `19991022` / `19990401` | `187586` / `187240` (`se:55`) | Verify capacity, causation and payment adjustments. The publisher dates differ between editions. |
| A-25, s. 56 | Partial Lean model. Seventy-five percent reduction based on current net employment income. `workingVictimReduction`. | `19990401` / `19990401` | `187587` / `187241` (`se:56`) | Verify entitlement and rounding. |
| A-25, s. 57 | Partial Lean model. Continuity treatment for ordinary relapse within two years. `ordinaryRelapseContinuity`. | `20220701` / `20220701` | `187588` / `187242` (`se:57`) | Choose reference date, maximize benefit, and apply new-accident rule beyond two years. |
| A-25, s. 57.1 | Partial Lean model. Higher of continuity or relapse-earnings indemnity in catastrophic cases. `catastrophicRelapseIndemnity`. | `20220701` / `20220701` | `258134` / `258138` (`se:57_1`) | Verify base amounts and timing. |
| A-25, s. 57.2 | Partial Lean model. Income floor beginning 12 months after relapse causing catastrophic injury. `catastrophicRelapseIncomeFloor`. | `20220701` / `20220701` | `258135` / `258139` (`se:57_2`) | Apply section 57 timing routes and determine qualifying 12-month Statistics Canada reference. |
| A-25, s. 58 | Partial Lean model. Excludes those amounts from section 57 first-paragraph indemnity. `excludedRelapseIndemnities`. | `19990401` / `19990401` | `187589` / `187243` (`se:58`) | Verify benefit category. |
| A-25, s. 59 | Partial Lean model. Greater eligible benefit without combining. `secondAccidentNonCumulation`. | `19990401` / `19990401` | `187590` / `187244` (`se:59`) | Separate benefits under sections 50, 55 and 56. |
| A-25, s. 60 | Partial Lean model. Severe and prolonged disability definition for death benefits. `seriousAndProlongedDisability`. | `20220608` / `20220608` | `187591` / `187245` (`se:60`) | Model parental substitution separately. Paragraph 1 is repealed in both editions. |
| A-25, s. 61 | Partial Lean model. Deemed dependant of unemployed victim. `deemedDependant`. | `19991022` / `19991022` | `187592` / `187246` (`se:61`) | Verify counterfactual dependency. |
| A-25, s. 62 | Partial Lean model. Reimbursement conditions and 15-hour limit. `psychologyCareReimbursement`. | `20101210` / `20101210` | `187593` / `187247` (`se:62`) | Apply prescribed rates and conditions and assess lump-sum benefit separately. |

## Sources and checks

- [French archive](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-25#se:40) · [English archive](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-25#se:40)
- [Lean model](../../QuebecLaw/AutomobileInsurance/CompensationAndDeathBenefits.lean) · [Examples](../../QuebecLaw/AutomobileInsurance/CompensationAndDeathBenefitsExamples.lean)

Legal review pending.
