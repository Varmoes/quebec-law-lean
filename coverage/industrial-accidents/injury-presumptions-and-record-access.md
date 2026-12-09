# Injury presumptions, employee protections and record access

[Industrial accidents](README.md) · [Coverage home](../README.md)

Sixteen operative provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| A-3.001, s. 28 | `section28EmploymentInjuryPresumed` covers injury at workplace while worker at work. Checked worker not at work. | `19990401` / `19990401` |
| A-3.001, s. 28.0.1 | `section28_0_1WorkConnectionPresumed` covers presumed work connection for injury or disease resulting from sexual violence by employer, legal-person employer's executive officer, or worker whose services employer uses. Checked perpetrator categories. | `20240927` / `20240927` |
| A-3.001, s. 28.0.2 | `section28_0_2EmploymentInjuryPresumed` covers disease within three months after sexual violence at workplace. Checked timing. | `20240927` / `20240927` |
| A-3.001, s. 28.1 | `section28_1NoiseRelatedClaimMayBeFiled` covers noise-induced hearing impairment diagnosis and regulatory eligibility. Checked missing eligibility. | `20211006` / `20211006` |
| A-3.001, s. 29 | `section29OccupationalDiseasePresumed` covers prescribed disease and disease-specific conditions met at diagnosis. Checked missing condition. | `20211006` / `20211006` |
| A-3.001, s. 30 | `section30OccupationalDiseaseEstablished` covers non-presumed, work-related and non-accident disease proved characteristic of the work or directly related to its peculiar risks. Checked accident exclusion. | `20211006` / `20211006` |
| A-3.001, s. 31 | `section31DeemedEmploymentInjury` covers injury or disease arising from care, lack of care, or prescribed treatment or rehabilitation activity. Excludes compensation under the three specified statutes. Checked automobile compensation exclusion. | `20221006` / `20221006` |
| A-3.001, s. 31.1 | `section31_1BenefitDates` covers filing-date deeming for specified benefits after more than three years from diagnosis. Moves manifestation date and any pre-filing incapacity date. Checked later incapacity and outside-scope benefit. | `20211006` / `20211006` |
| A-3.001, s. 32 | `section32EmployerActionProhibited`, `section32RemedyAvailable` cover prohibited employment-related actions and grievance or Commission complaint routes. Checked refusal to reinstate and unavailable grievance. | `20221006` / `20221006` |
| A-3.001, s. 33 | `section33EmployerContributionProhibited`, `section33CommissionMayOrderRepayment`, `section33RepaymentOrderExecutoryAsFinalUnappealableJudgment`, `section33AssociationMemberContributionAvailable` cover prohibited contributions, repayment order, filing consequences and qualifying association member contributions. Checked each route. | `20220406` / `20220406` |
| A-3.001, s. 34 | `section34NewEmployerAssumesWorkerObligations`, `section34NewEmployerAssumesAssessment`, `section34AssessmentIncludesComputableAmount` cover transfer and judicial-sale treatment and computation without prior assessment notice. Checked same-activity judicial sale and assessment distinction. | `20160101` / `20160101` |
| A-3.001, s. 35 | `section35OtherPartysObligationsContinue` covers independent compliance by worker and employer. Checked employer default. | `19990401` / `19990401` |
| A-3.001, s. 36 | `section36FreeFullRecordAccess` covers beneficiary or expressly authorized person's free access to full record on beneficiary or applicable deceased worker. Checked deceased-worker record. | `19990401` / `19990401` |
| A-3.001, s. 37 | `section37FreeAssessmentRecordAccess` covers employer or expressly authorized person's free access to employer classification, assessment and cost record. Checked irrelevant record. | `19990401` / `19990401` |
| A-3.001, s. 38 | `section38FreeInjuryRecordAccess`, `section38CommissionMustNotifyWorker` cover four employer access bases including post-transaction assessment, express authorization, medical access limited to designated health professional, and notice to worker. Checked both access types and notification. | `20251208` / `20251208` |
| A-3.001, s. 38.1 | `section38_1UseOrCommunicationPermitted` restricts use or communication of s. 38 information to the exercise of employer's rights under the Act. Checked unauthorized purpose. | `20240927` / `20240927` |

## Remaining work

Identify qualifying workplace, relationship, perpetrator, diagnosis, disease and risks, and assess causation, compensation exclusions and rebuttal of presumptions. Apply regulations and actual statutory time calculations, prove remedies and contribution or assessment facts, and integrate benefit valuation and review procedures. Determine the correct record basis, explicit authorizations, medical record scope and access notifications, and prove actual purpose of use or disclosure. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/A-3.001#se:28)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/A-3.001#se:28)
· [Model](../../QuebecLaw/IndustrialAccidents/InjuryPresumptionsAndRecordAccess.lean)
· [Examples](../../QuebecLaw/IndustrialAccidents/InjuryPresumptionsAndRecordAccessExamples.lean)
