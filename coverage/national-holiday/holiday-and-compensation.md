# National Holiday and compensation

[National Holiday Act](README.md) · [Coverage home](../README.md)

Six operative sections have mechanically checked partial Lean models. Sections 3 and 7 are repealed. Dates are section-level publisher markers from the archived bilingual XML. Version applicability and legal review remain open.

| Provision | Modeled scope or status | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| F-1.1, s. 1 | June 24 as National Holiday. | `19990401` / `19990401` | Connect to a calendar and versioned holiday sources. |
| F-1.1, s. 2 | Employee-specific June 25 substitution for sections 4–6 when June 24 is Sunday and Sunday is ordinarily nonworking. | `20070608` / `20070608` | Compute calendar weekdays and determine regular working days. |
| F-1.1, s. 3 | Repealed. Inventory only. | `19990401` / `19990401` | Historical applicability if needed. |
| F-1.1, s. 4 | Exact 1/20 or 1/60 fraction using applicable wage window and eligible tips. | `20030501` / `20030501` | Derive pay periods under the statutory substitution, connect Taxation Act sections 42.11 and 1019.4, and determine payroll rounding. The overtime exclusion is represented expressly in the four-week wage input. |
| F-1.1, s. 5 | Wages for work performed and indemnity or adjacent one-day compensatory holiday if work continues by nature of activities. | `19990401` / `19990401` | Determine establishment or service nature and verify the leave date. |
| F-1.1, s. 6 | Equivalent compensatory leave for an ordinarily nonworking holiday, statutory indemnity alternative on specified pay basis, and timing with annual leave exception. | `19990401` / `19990401` | Establish pay basis, regular day duration, adjacent working day and agreement for leave during the annual leave exception. |
| F-1.1, s. 7 | Repealed. Inventory only. | `20030501` / `20030501` | Historical applicability if needed. |
| F-1.1, s. 8 | Exception for greater indemnities or longer compensatory leave under an agreement. | `20030501` / `20030501` | Review the legal effect of French “d’ordre public” and English “public statute.” Subparagraph (b) is repealed. |

- [Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/F-1.1)
- [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/F-1.1)
- [Archived provision inventory](../../inventory/2026-12-08/f-1.1-articles.csv)
- [Lean models](../../QuebecLaw/NationalHoliday/HolidayAndCompensation.lean)
- [Checked examples](../../QuebecLaw/NationalHoliday/HolidayAndCompensationExamples.lean)
