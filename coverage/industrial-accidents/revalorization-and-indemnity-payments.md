# Revalorization and indemnity payments

[Act respecting industrial accidents and occupational diseases](README.md) · [Coverage home](../README.md)

Thirteen operative provisions have partial, mechanically checked Lean models. Section 127 is repealed. No decimal sections occur in this range in the bilingual XML export. Dates are publisher markers.

| Provision | Modeled scope or inventory status | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| A-3.001, s. 118 | January 1 revalorization for listed amounts and first-paragraph section 102 death indemnity. | `19990401` / `19990401` | Establish amount source and applicable version. |
| A-3.001, s. 119 | Multiply by the current-to-prior-year CPI ratio. | `19990401` / `19990401` | Validate the applicable annual inputs and rounding. |
| A-3.001, s. 120 | Annual CPI average, Commission discretion when December 1 data are incomplete, and methodological adjustment trigger. | `19990401` / `19990401` | Load the 12 Canadian monthly indices before November 1 of the preceding year and apply the August 19, 1985 methodology where required. |
| A-3.001, s. 121 | Average rounded to one decimal place, raising the retained digit where the next digit exceeds four. | `19990401` / `19990401` | Trace official source values and their units. |
| A-3.001, s. 122 | CPI ratio rounded to three decimal places, raising the retained digit where the next digit exceeds four. | `19990401` / `19990401` | Trace official annual indices. |
| A-3.001, s. 123 | Nearest-dollar rounding, with exact product preserved for Schedule V. | `19990401` / `19990401` | Confirm the model’s upward rounding convention for exact half-dollar ties. |
| A-3.001, s. 124 | Commission payment from the fifteenth full day, plus the first fourteen full days where the statutory conditions are met. | `19990401` / `19990401` | Establish entitlements, actual days or day fractions, employer obligation and section 199 certificate. |
| A-3.001, s. 125 | Biweekly pension as the default payment interval. | `19990401` / `19990401` | Determine any applicable alternative under section 131. |
| A-3.001, s. 126 | Qualifying employer payments can be reimbursed through withholding, excluding wage-difference payments. | `19990401` / `19990401` | Verify payment dates, purposes and funds withheld. |
| A-3.001, s. 127 | Repealed. Inventory only. | `19990401` / `19990401` | Historical text and applicability. |
| A-3.001, s. 128 | Continued payment after medically advised return followed by injury-related abandonment that day. | `19990401` / `20211006` | Establish advice, timing and cause. Publisher date markers differ. |
| A-3.001, s. 129 | Discretionary advances and recovery limits after dismissal or partial grant, including bad faith and other public compensation. | `19990401` / `19990401` | Determine the overlap if both grounds are raised and establish overpayment and other entitlement. |
| A-3.001, s. 130 | Direct deposit with consent to a qualifying account. | `20010701` / `20010701` | Verify consent, account ownership and financial institution status. |
| A-3.001, s. 131 | Capital installments up to one year, alternative intervals and a mixed rehabilitation payment route. | `19990401` / `19990401` | Calculate representative capital and determine the ordered payment intervals. |

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:118) · [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:118) · [Lean models](../../QuebecLaw/IndustrialAccidents/RevalorizationAndIndemnityPayments.lean) · [Checked examples](../../QuebecLaw/IndustrialAccidents/RevalorizationAndIndemnityPaymentsExamples.lean)
