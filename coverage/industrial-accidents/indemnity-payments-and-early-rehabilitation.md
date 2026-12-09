# Indemnity payments and early rehabilitation

[Industrial accidents](README.md) · [Coverage home](../README.md)

Twenty operative provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| A-3.001, s. 132 | `section132Cessation`, `section132ReportQualifies` cover earliest return notice or qualifying report receipt, subject to s. 48 where return period expired at consolidation. Checked earliest date and exception. | `20221006` / `20221006` |
| A-3.001, s. 133 | `section133IncomeReplacementRecovery` covers recovery of non-entitled payment since consolidation when worker knew required facts and did not promptly inform employer under s. 274. Checked both conditions. | `20210125` / `20211006` |
| A-3.001, s. 134 | `section134OrdinaryPaymentDate`, `section134EarlierPaymentAvailable` cover later of finality or end of s. 101 payment period and early spouse-rehabilitation payment exception. Checked later date and finality. | `19990401` / `19990401` |
| A-3.001, s. 135 | `section135DeathCompensationInterestTerms` covers death-date accrual, regulated rate, daily capitalization and inclusion in compensation. Checked all terms. | `19990401` / `19990401` |
| A-3.001, s. 136 | `section136Section101CeasesInMonth` identifies the month after entitled spouse dies. Checked year-boundary sequence. | `19990401` / `19990401` |
| A-3.001, s. 137 | `section137PayCustodian`, `section137Section102FirstParagraphCeasesInMonth` cover custodian payment and cessation next month after death or majority. Checked both. | `19990401` / `19990401` |
| A-3.001, s. 138 | `section138Section102SecondParagraphPaymentDate` covers term-end payment for majority reached in term, or end of three months after majority between terms. Checked between-term route. | `19990401` / `19990401` |
| A-3.001, s. 139 | `section139PaymentDate` covers payment timing for s. 101.1 full-time adult child and s. 104 benefits by reference to worker death in or between terms. Checked in-term route. | `20090618` / `20090618` |
| A-3.001, s. 140 | `section140PaymentCondition` covers final decision and educational certificate of full-time registration and regular attendance. Checked missing certificate content. | `19990401` / `19990401` |
| A-3.001, s. 141 | `section141Recipient`, `section141PublicCuratorMustBeNotified` cover tutor, mandatary, Commission designee fallback and Public Curator notice except for mandatary. Checked fallback and exception. | `20221101` / `20221101` |
| A-3.001, s. 142 | `section142MayReduceOrSuspend` covers inaccurate or withheld information, lack of authorization, and qualified worker conduct without valid reason including medical examination, cure, treatment, rehabilitation, temporary assignment and employer notice. Checked serious danger and valid reason exceptions. | `20221006` / `20221006` |
| A-3.001, s. 143 | `section143RetroactivePaymentFrom` covers possible retroactive payment from reduction or suspension if its ground has ended. Checked date. | `19990401` / `19990401` |
| A-3.001, s. 144 | `section144IndemnityUnassignableAndNontaxable`, `section144SeizurePermitted`, `section144DeductionRecipient` cover protections, 50% support-debt exception and statutory deductions to Minister or Retraite Québec. Checked cap and pension deduction condition. | `20160101` / `20160101` |
| A-3.001, s. 144.1 | `section144_1Paragraph2DeductionRemittedToPayingEmployer`, `section144_1Paragraph6EmployerReimbursement` cover same-period deduction and capped expense reimbursement on Labour Standards Act or equivalent collective agreement orders. Checked same-period gate and cap. | `20040601` / `20040601` |
| A-3.001, s. 145 | `section145EarlyReintegrationMeasureAvailable`, `section145WorkplaceReinstatementMeasuresAvailable` cover pre-consolidation measures after claim acceptance, vocational reintegration, and measures with employer in collaboration with worker and employer. Checked collaboration. | `20221006` / `20221006` |
| A-3.001, s. 145.1 | `section145_1EarlyNonReintegrationMeasureAvailable` covers pre-consolidation non-vocational rehabilitation requiring a likely personal program and health need, subject to prescribed conditions. Checked purpose gate. | `20221006` / `20221006` |
| A-3.001, s. 145.2 | `section145_2SubmissionBeforeGrantOrImplementationRequired`, `section145_2HealthProfessionalMustApprove` cover pre-submission with no-health-effect exception and professional approval on finding appropriateness. Checked both. | `20221006` / `20221006` |
| A-3.001, s. 145.3 | `section145_3EarlyMeasureCessationDate`, `section145_3MayCarryIntoPersonalProgram` cover earliest of three cessation events and maintenance or inclusion in s. 146 program. Checked earliest date and carry-over. | `20221006` / `20221006` |
| A-3.001, s. 145.4 | `section145_4MeasureMustBeInterrupted` covers only measures compromising temporary assignment. Checked non-interference. | `20221006` / `20221006` |
| A-3.001, s. 145.5 | `section145_5EmployerMaySelectSection180Option` covers employer choice under s. 180 second paragraph for measures under s. 145 second paragraph, subject to regulatory rules. Checked rule condition. | `20221006` / `20221006` |

## Remaining work

Prove eligibility, return-to-work notices, consolidation reports and the statutory deadlines, and integrate s. 48, recovery and employer notice procedures. Determine actual compensation and benefit dates, school terms, certification, legal capacity and representative status. Apply normative interest rates and deduction rules and compute payments or adjustments from verified inputs. Determine medical opinions, recognized treatment and rehabilitation conditions, suitability, professional approval and when a measure compromises temporary assignment. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:132)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:132)
· [Model](../../QuebecLaw/IndustrialAccidents/IndemnityPaymentsAndEarlyRehabilitation.lean)
· [Examples](../../QuebecLaw/IndustrialAccidents/IndemnityPaymentsAndEarlyRehabilitationExamples.lean)
