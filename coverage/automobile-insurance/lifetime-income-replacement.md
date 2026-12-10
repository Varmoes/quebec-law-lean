# Lifetime income replacement

[Automobile insurance regulation coverage](regulations.md)

Both archived editions of A-25, r. 2.2 carry an in-force flag and a document version date of July 1, 2022. The models represent classified calculation inputs and preserve two readings of qualifying days for bilingual legal review.

| Provision | Status | Publisher dates FR / EN | XML IDs FR / EN | Modeled scope and remaining work |
|---|---|---|---|---|
| A-25, r. 2.2, s. 1 | Partial | 20220701 / 20220701 | 230935 / 230931 | Models the two age-dependent reference dates, the 14,610-day cap and the 40% formula. The French text lists the two categories separately, while English joins them with “and.” The examples distinguish counting the categories separately from requiring both predicates on each day. Verify interpretation, entitlement history, section 55 reductions and the section 83.29 suspension classification. |
| A-25, r. 2.2, s. 2 | Partial | 20220701 / 20220701 | 230936 / 230932 | Each eligible accident indemnity is computed separately. Verify entitlement and base inputs for each award. |
| A-25, r. 2.2, s. 3 | Partial | 20220701 / 20220701 | 230937 / 230933 | Computes exact whole cents with upward rounding when the third dollar decimal exceeds four. Verify source precision of the input base award. |

Independent legal review remains open. [Lean model](../../QuebecLaw/AutomobileInsurance/LifetimeIncomeReplacement.lean) · [Checked examples](../../QuebecLaw/AutomobileInsurance/LifetimeIncomeReplacementExamples.lean)
