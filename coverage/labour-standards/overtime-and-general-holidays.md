# Overtime and statutory general holidays

[Act respecting labour standards](README.md) · [Coverage home](../README.md)

Ten operative provisions have partial, mechanically checked Lean models. Two repealed provisions are recorded in the inventory. Dates are section-level markers from the official bilingual XML export. Sections 57, 59.1, 62 and 65 carry different French and English markers.

| Provision | Modeled scope or inventory status | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| N-1.1, s. 56 | Annual leave and paid statutory general holidays count as workdays for overtime. | `19990401` / `19990401` | Carry the workdays into overtime calculation. |
| N-1.1, s. 57 | Deemed work for required waiting where available at the workplace, employer-granted breaks subject to section 79, required travel and required trials or training. | `20230608` / `20030501` | Apply section 79 and determine times and employer requirements. |
| N-1.1, s. 58 | Reporting-pay trigger, exclusions and greater of the three-hour amount or the supplied section 55 amount. | `20230608` / `20230608` | Calculate any section 55 entitlement and determine superior force or qualifying short-duration work. |
| N-1.1, s. 59 | Repealed. Inventory only. | `20030501` / `20030501` | Historical text and applicability. |
| N-1.1, s. 59.0.1 | Daily, weekly and short-notice refusal grounds with schedule, territory, notice, emergency and professional exceptions. | `20230608` / `20230608` | Apply section 53 and establish timing, duties, territory, superior force, property risk and professional requirements. |
| N-1.1, s. 59.1 | Paid-day exclusion from the division under a collective agreement or decree and for qualifying employees at the same establishment, together with the tip-inclusive wage base. | `20230608` / `20030501` | Apply the Taxation Act sections and verify statutory and negotiated paid-day counts excluding the National Holiday. |
| N-1.1, s. 60 | Holiday calendar labels, Easter choice and substitution of July 2 when July 1 is Sunday. | `20030501` / `20030501` | Calculate calendar dates and verify the employer’s election. |
| N-1.1, s. 61 | Repealed. Inventory only. | `19990401` / `19990401` | Historical text and applicability. |
| N-1.1, s. 62 | Exact holiday indemnity fraction with separate ordinary and commission-based wage windows. | `20230608` / `20030501` | Calculate complete pay weeks and qualifying wages, and determine rounding. |
| N-1.1, s. 63 | Wages for holiday work plus indemnity or a qualifying compensatory day, with any longer negotiated period. | `20230608` / `20230608` | Verify wages, actual leave dates and agreement or decree terms. |
| N-1.1, s. 64 | Indemnity or one compensatory day when a holiday falls during annual leave or outside the regular schedule. | `20230608` / `20230608` | Verify regular schedules, dates and applicable agreement or decree. |
| N-1.1, s. 65 | Absence on either adjacent working day disqualifies where there is neither authorization nor valid cause. | `20230608` / `20030501` | Identify actual working days and assess authorization and valid cause. |

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/N-1.1#se:56) · [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/N-1.1#se:56) · [Lean models](../../QuebecLaw/LabourStandards/OvertimeAndGeneralHolidays.lean) · [Checked examples](../../QuebecLaw/LabourStandards/OvertimeAndGeneralHolidaysExamples.lean)
