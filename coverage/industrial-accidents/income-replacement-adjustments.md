# Income replacement adjustments, deductions and insurable earnings

[Industrial accidents](README.md) · [Coverage home](../README.md)

Fifteen provisions have partial Lean models and compiler-checked examples.
Dates are publisher XML metadata. Legal review is pending.

| Provision | Modeled scope | Publisher date FR / EN |
|---|---|---|
| A-3.001, s. 52 | Reduction by weighted net earnings from new employment. | `19990401` / `19990401` |
| A-3.001, s. 53 | Age-60 qualification, employment-linked entitlement routes and restoration after early termination of suitable work by employer. | `20221006` / `20221006` |
| A-3.001, s. 54 | Review at two years on gross-income comparison and reduction to weighted net difference. | `19990401` / `19990401` |
| A-3.001, s. 55 | Further reviews after three years and every five thereafter, subject to income thresholds and age 65. | `19990401` / `19990401` |
| A-3.001, s. 56 | Ordinary age-related reductions and impairment-onset timetable for older injury, with separate French and English qualification rules. | `19990401` / `19990401` |
| A-3.001, s. 57 | Earliest entitlement-ending event, with four-year incapacity rule when injured at age 64 or above. | `19990401` / `19990401` |
| A-3.001, s. 58 | Special three-month continuation to spouse after death unrelated to injury. | `19990401` / `19990401` |
| A-3.001, s. 59 | Employer net-wage obligation for qualifying lost part of onset day. | `19990401` / `19990401` |
| A-3.001, s. 60 | Exact 90% numerator for scheduled work in initial 14 full days, certificate for ordinary pay time, overdue interest trigger and overpayment recovery. | `19990401` / `19990401` |
| A-3.001, s. 61 | Post-return wages during required care, examination or rehabilitation, with reimbursement exception for employer-requested examination. | `19990401` / `19990401` |
| A-3.001, s. 62 | Net wage deductions, applicable tips and supplied section 60 gross cap. | `20060101` / `20060101` |
| A-3.001, s. 63 | Weighted statutory deductions, annual publication and higher income bracket where between brackets. | `20060101` / `20060101` |
| A-3.001, s. 64 | Current table and family situation at manifestation of injury on recalculation. | `19990401` / `19990401` |
| A-3.001, s. 65 | Annual gross minimum wage basis and insurable maximum. | `19990401` / `19990401` |
| A-3.001, s. 66 | 1985 baseline, wage-sum ratio and upward $500 rounding, plus method-change threshold. | `19990401` / `19990401` |

## Remaining work

Resolve section 56's French “au moins 64 ans” and English “64 years
of age” wording. The model exposes both routes without selecting one.
Verify how recurring review stops after a historical trigger and how
negative differences should be treated. Current monetary remainders use
nonnegative amounts. Connect indemnity calculations, medical certificates,
daily capitalization, applicable tax and contribution data, and the
actual annual published tables. Determine wage-sum datasets, the October
1 data fallback and methodology adjustment, and confirm rounding at an
exact $500 multiple. Establish historical applicability and calendar
intervals.

[Act respecting industrial accidents and occupational diseases, French, sections 52–66](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:52)
· [Act respecting industrial accidents and occupational diseases, English, sections 52–66](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:52)
· [Model](../../QuebecLaw/IndustrialAccidents/IncomeReplacementAdjustments.lean)
· [Examples](../../QuebecLaw/IndustrialAccidents/IncomeReplacementAdjustmentsExamples.lean)
