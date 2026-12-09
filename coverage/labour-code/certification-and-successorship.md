# Certification ballots, revocation and successorship

[Labour Code](README.md) · [Coverage home](../README.md)

Sixteen operative provisions have partial, mechanically checked Lean models. One repealed provision is recorded. Dates are publisher XML metadata.

| Provision | Modeled scope and checked examples | Publisher date FR / EN |
|---|---|---|
| C-27, s. 37 | `section37SecretBallotRequired`, `section37MayCompete` cover 35–50% petitioning threshold, absolute-majority exception, and qualified participation. Checked both boundaries and incumbent. | `20160101` / `20160101` |
| C-27, s. 37.1 | `section37_1NewBallotRequired`, `section37_1ExcludedFromNewBallot`, `section37_1TwoAssociationWinnerCertified` cover combined absolute majority of eligible voters, rerun excluding lowest for more than two, and highest-vote certification with two. Checked both decisions and exclusion. | `20160101` / `20160101` |
| C-27, s. 37.2 | `section37_2TribunalMustSetRules`, `section37_2TribunalMayGiveMeasuresOrInstructions` cover ballot rules and discretionary directions. Checked necessity. | `20160101` / `20160101` |
| C-27, s. 38 | `section38EmployerMustFacilitate`, `section38EmployeeMustVote` cover facilitation and employee obligation unless legitimately excused. Checked excuse. | `20160101` / `20160101` |
| C-27, s. 39 | `section39TribunalMayDecide` covers certification questions during own-motion investigation or on interested request. Checked employee status. | `20160101` / `20160101` |
| C-27, s. 39.1 | `section39_1DecisionTimely`, `section39_1LabourRelationsOfficerProcedureCompliant`, `section39_1AdministrativeLabourTribunalAct35Applies` cover 60-day decision, representations, documents and officer exception. Checked deadlines and exceptions. | `20160101` / `20160101` |
| C-27, s. 40 | `section40RenewalPermitted` covers the three-month waiting period and inadmissibility or reorganization exceptions. Checked transit authority exception. | `20200615` / `20200615` |
| C-27, s. 41 | `section41CancellationAvailable`, `section41EmployerMayRequestExamination`, `section41OfficerReportCompliant`, `section41ReportContestTimely` cover statutory period, cessation or lost majority, employer request, report recipients, and ten-day written contest. Checked timing and procedure. | `20160101` / `20160101` |
| C-27, s. 42 | `section42InterimOrderAvailable`, `section42AgreementConditionsAndSection60Continue` cover suspension of negotiation and strike or lockout period, prevention of renewal, and preservation of conditions until decision. Checked interim order and end. | `20160101` / `20160101` |
| C-27, s. 43 | `section43PriorCertificationAnnulled` covers automatic annulment for same group. Checked different group. | `19990401` / `19990401` |
| C-27, s. 44 | `section44AgreementRenewalBarredAndAssociationLosesBenefits` covers loss of rights and renewal bar on cancellation. Checked effect. | `19990401` / `19990401` |
| C-27, s. 45 | `section45ExistingCertificationAgreementAndProceedingsPreserved`, `section45NewEmployerSucceeds` cover preservation and substitution despite structural change, except partial operation transfer missing most characterizing elements. Checked preservation and partial-transfer condition. | `20040201` / `20040201` |
| C-27, s. 45.1 | Repealed. | `20040201` / `20040201` |
| C-27, s. 45.2 | `section45_2AgreementDeemedExpiredAtTransfer`, `section45_2NewEmployerReleased`, `section45_2WaiverLeavesCertificationWithTransferor` cover partial-transfer expiration, public-sector exception, special waiver and transferor protection. Checked all. | `20160101` / `20160101` |
| C-27, s. 45.3 | `section45_3FederalInstrumentsDeemedQuebecAndPendingProceedingsContinue`, `section45_3BoundEmployer`, `section45_3PartialTransferRulesApply` cover federal-to-Québec transition, continuity, substitution and application of partial-transfer rules. Checked each route. | `20040201` / `20040201` |
| C-27, s. 46 | `section46TribunalMustDisposeOfApplicationQuestion`, `section46MaySettleDifficultyOrImplementAgreement`, `section46MultiAssociationMeasureAvailable`, `section46SeniorityListsMerge`, `section46SuccessiveBindingAvailable`, `section46AntiAvoidanceRemedyAvailable` cover Tribunal jurisdiction and remedial authorities including anti-avoidance motion by day 30. Checked all categories. | `20160101` / `20160101` |
| C-27, s. 46.1 | `section46_1ApplicabilityDecisionTimely` covers 90-day decision on applicable motion. Checked day 91. | `20160101` / `20160101` |

## Remaining work

Establish actual bargaining units, memberships, eligible votes, valid ballots and any tie treatment. Compute statutory deadlines and prove the applicable period under ss. 22 and 111.3. Assess representation, restructuring, successorship and its exceptions, seniority and applicable collective agreement, anti-avoidance purpose, and discretionary Tribunal orders. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-27#se:37)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-27#se:37)
· [Model](../../QuebecLaw/LabourCode/CertificationAndSuccessorship.lean)
· [Examples](../../QuebecLaw/LabourCode/CertificationAndSuccessorshipExamples.lean)
