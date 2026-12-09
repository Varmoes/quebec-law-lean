# Annual leave and rest

[Labour standards](README.md) · [Coverage home](../README.md)

Seventeen operative provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| N-1.1, s. 66 | `section66ReferenceYearMonths`, `section66DefaultCalendarBounds`, `section66ReferenceYearStart` cover twelve consecutive months, May 1 to April 30, and agreement or decree exception. Checked default bounds and alternate start. | `20230608` / `19990401` |
| N-1.1, s. 67 | `section67LeaveWorkingDays` covers one working day per completed month of uninterrupted service with same employer during reference year, maximum two weeks. Checked cap. | `20230608` / `19990401` |
| N-1.1, s. 68 | `section68ConsecutiveWeeksMinimum` covers two consecutive weeks for one year of uninterrupted service with same employer during reference year. Checked two-week minimum. | `20230608` / `19990401` |
| N-1.1, s. 68.1 | `section68_1AdditionalUnpaidDays`, `section68_1SchedulingCompliant` cover requested unpaid addition to three weeks, no immediacy requirement, indivisibility and no indemnity replacement. Checked additional days and scheduling. | `20230608` / `20230608` |
| N-1.1, s. 69 | `section69ConsecutiveWeeksMinimum` covers three consecutive weeks after three years of uninterrupted service with same employer at reference year end. Checked threshold. | `20230608` / `20190101` |
| N-1.1, s. 70 | `section70OrdinaryTimingCompliant`, `section70MayDeferDueToAbsence`, `section70IndemnityDueIfNotDeferred`, `section70InsuranceContinues` cover twelve-month timing, collective exceptions, advance leave, protected absence deferral or payment, reservists, and insurance continuity. Checked ordinary and exceptional routes. | `20230608` / `20180612` |
| N-1.1, s. 71 | `section71DivisionPermitted` covers requested two periods with employer closure exception, historical closure route, consensual additional division, and one-week floor. Checked closure limits and floor. | `20230608` / `19990401` |
| N-1.1, s. 71.1 | `section71_1DivisionOutcome` covers special terms in collective agreement or decree allowing or prohibiting division. Checked overriding prohibition. | `19990401` / `19990401` |
| N-1.1, s. 72 | `section72NoticeCompliant` covers employee entitlement to know dates four weeks ahead. Checked threshold. | `20230608` / `20230608` |
| N-1.1, s. 73 | `section73ReplacementByIndemnityPermitted` covers special agreement or decree, or employee request for third-week replacement when establishment closes two weeks. Checked third-week route. | `20230608` / `19990401` |
| N-1.1, s. 74 | `section74OrdinaryIndemnity`, `section74EnhancedIndemnityApplicable`, `section74WeeklyAverageIndemnity`, `section74HigherRegulatoryIndemnityAvailable`, `section74EnhancedIndemnityCapped` cover gross wage rates, protected absence and multiples, proportional partial leave, regulatory enhancement and counterfactual cap. Checked exact fraction and cap. | `20230608` / `20230608` |
| N-1.1, s. 74.1 | `section74_1DiscriminatoryLeaveTreatmentBarred` covers same-establishment and task comparators, adverse leave duration or indemnity calculation, and employment status as sole reason. Checked cause condition. | `20230608` / `20190101` |
| N-1.1, s. 75 | `section75PaymentPermitted` covers lump sum before leave, regular wage payment, special terms and seasonal or intermittent wage inclusion. Checked absence of seasonal justification. | `20230608` / `20230608` |
| N-1.1, s. 76 | `section76TerminationIndemnity` covers compensation for unused leave plus 4% or 6% of current-year gross wages where employment ended before all entitled days taken. Checked both components. | `20230608` / `20230608` |
| N-1.1, s. 77 | `section77SpecificAnnualLeaveProvisionApplies` covers student, commission-only worker and recognized trainee exemptions, with regulatory restoration for students. Checked commission and restoration gates. Paragraphs 1 and 6 are repealed. | `20230608` / `20180713` |
| N-1.1, s. 78 | `section78WeeklyRestRequirementMet`, `section78MayPostponeFarmWorkersRestToNextWeek` cover 32 consecutive hours, statutory exceptions and farmworker postponement by consent. Checked short rest and missing consent. | `20230608` / `20030501` |
| N-1.1, s. 79 | `section79MealBreakRequired`, `section79MealBreakMinutes`, `section79MealBreakMustBePaid` cover five hours of consecutive work, 30-minute meal break, exception for collective agreement or decree and remuneration when worker cannot leave workstation. Checked duration and payment. | `20230608` / `20230608` |

## Remaining work

Establish service bands, reference years, applicable agreement or decree exceptions, leave timing and employer decisions. For monetary calculations, verify gross wages, legally computed weekly averages, working days and positive denominators, statutory absence categories, and monetary rounding. Evaluate the actual award where service-band rules overlap, applicable exemptions, payment and comparator facts. For s. 79, the model treats 300 minutes as reaching the five-hour threshold; assess scheduling under the English and French formulations and applicable special terms. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/N-1.1#se:66)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/N-1.1#se:66)
· [Model](../../QuebecLaw/LabourStandards/AnnualLeaveAndRest.lean)
· [Examples](../../QuebecLaw/LabourStandards/AnnualLeaveAndRestExamples.lean)
