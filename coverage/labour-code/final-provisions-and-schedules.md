# Holidays, final provisions and schedules

[Labour Code](README.md) · [Coverage home](../README.md)

Seven operative entries have partial, mechanically checked Lean models. Two repealed entries and one provision that ceased to have effect are recorded. Dates are publisher XML metadata.

| Provision | Modeled scope or status | Publisher date FR / EN |
|---|---|---|
| C-27, s. 151 | Repealed. | `20160101` / `20160101` |
| C-27, s. 151.1 | `section151_1IsHoliday` covers all listed days and designated holidays. Checked July 2 where July 1 was Sunday, first September Monday and second October Monday. | `20160101` / `20160101` |
| C-27, s. 151.2 | `section151_2Deadline` extends a fixed holiday deadline to the next following working day. Checked replacement. | `20160101` / `20160101` |
| C-27, s. 151.3 | `section151_3PeriodDayIsHoliday`, `section151_3And4DeadlineOffset` cover exclusion of trigger date, inclusion of terminal date, counting of holidays subject to s. 151.4, extension if terminal day is holiday and Saturday treatment. Checked ordinary period and weekend extension. | `20160101` / `20160101` |
| C-27, s. 151.4 | `section151_4ExcludesHolidays`, `section151_3And4DeadlineOffset` omit holidays for Code periods to do a thing that do not exceed ten days. Checked 10/11-day boundary and skipped weekend dates. | `20160101` / `20160101` |
| C-27, s. 152 | `section152EvidenceBarApplies` covers evidence of informing an investigation or prosecution under the Code, or identifying the informer. Checked both purpose and proceeding gates. | `19990401` / `19990401` |
| C-27, s. 152.1 | `section152_1CodeAdministrator` identifies the Minister of Labour as responsible for Code administration. Checked named minister. | `20160101` / `20160101` |
| C-27, s. 153 | Ceased to have effect on April 17, 1987. | `19990401` / `19990401` |
| C-27, Schedule I | Repealed. Publisher XML identifier `sc-nb:1`. | `20160101` / `20160101` |
| C-27, Repeal Schedule | `repealScheduleSectionPreserved`, `repealScheduleRepealApplies` cover repeal of former chapter 141 as in force December 31, 1977 on commencement of revised C-27, except ss. 136a–140c. Checked both edges and adjacent citations. Publisher XML identifier `sc-nb:2`. | `19990401` / `19990401` |

## Remaining work

Validate dates, Easter-related dates and applicable proclamations against authoritative records. The period model uses a supplied contiguous calendar beginning on the day after the trigger, requires a positive period, and reports no result if the calendar is too short. Determine whether a specific period is fixed to do a thing and how specialized provisions or alternate time-computation rules interact. Assess whether evidence is protected in the proceeding and establish historic chapter and commencement facts for repeal. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-27#se:151)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-27#se:151)
· [Model](../../QuebecLaw/LabourCode/FinalProvisionsAndSchedules.lean)
· [Examples](../../QuebecLaw/LabourCode/FinalProvisionsAndSchedulesExamples.lean)
