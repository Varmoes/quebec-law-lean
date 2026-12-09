# Adult tutorship ending and temporary representation

[Persons](README.md) · [Coverage home](../../README.md)

The operative provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope or status | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 289 | Adult under tutorship retains administration of work proceeds subject to contrary court decision. | `article289AdultRetainsAdministrationOfWorkProceeds`, checked default and court override. | `19990401` / `19990401` |
| CCQ-1991, art. 289.1 | Prior council authorization for classified transactions, or court seeking council advice when relevant value exceeds $40,000. Grounds and specified terms for loans, onerous alienation and security. | `article289_1RequiredAuthorizer`, `article289_1LoanOnerousAlienationOrSecurityConditions`; checked allocation, permitted necessity and serious-risk bar on wish route. | `20221101` / `20221101` |
| CCQ-1991, art. 290 | Possible annulment or reduction for pre-tutorship acts on proof of notorious or known incapacity at the time. | `article290PreTutorshipReliefAvailable`, checked knowledge and temporal limitation. | `19990401` / `20151101` |
| CCQ-1991, art. 291 | Repealed. | Historical entry. | `20221101` / `20221101` |
| CCQ-1991, art. 292 | Repealed. | Historical entry. | `20221101` / `20221101` |
| CCQ-1991, art. 293 | Repealed. | Historical entry. | `20221101` / `20221101` |
| CCQ-1991, art. 294 | Repealed. | Historical entry. | `20221101` / `20221101` |
| CCQ-1991, art. 295 | Adult tutorship ends by release judgment, adult's death, or expiry of the prescribed time to contest a report attesting the end of incapacity or representation need. | `article295AdultTutorshipEnds`, checked expiry route. | `20221101` / `20221101` |
| CCQ-1991, art. 296 | Adult can confirm otherwise null acts after release and any required accounting. | `article296MayConfirmOtherwiseNullAct`, checked conditional accounting. | `20221101` / `20221101` |
| CCQ-1991, art. 296.1 | Renunciation needs a replacement's acceptance. Without it, judicial relief application needs serious reason, opportune timing and council notice. | `article296_1TutorMayRenounce`, `article296_1TutorMayApplyForRelease`; checked both routes. | `20221101` / `20221101` |
| CCQ-1991, art. 296.2 | Acceptance filed with court, clerk's notices to adult, original tutor and qualified interveners, and automatic replacement after 30 days without objection. Clerk's attestation and prompt transmission to adult, both tutors, council and Public Curator. | `article296_2ReplacementTakesEffect`, `article296_2AttestationDutyDischarged`; checked objection and attestation. | `20221101` / `20221101` |
| CCQ-1991, art. 297 | Vacancy does not end tutorship. Replacement may accept. Otherwise council must initiate appointment and interested persons, including Public Curator, may initiate it. | `article297TutorshipContinuesDuringVacancy`, `article297VacancyResponse`; checked continuation and appointment route. | `20221101` / `20221101` |
| CCQ-1991, art. 297.1 | Court may authorize temporary representation for a specific act when established incapacity requires it. Resulting incapacity is temporary, act-specific and solely in adult's favour. | `article297_1CourtMayAuthorizeSpecificAct`, `article297_1IncapacityApplies`; checked establishment and scope. | `20221101` / `20221101` |
| CCQ-1991, art. 297.2 | Eligible applicant or representative categories and adult's own application. | `article297_2MayApply`, `article297_2MayBeDesignated`; checked adult and Public Curator. | `20221101` / `20221101` |
| CCQ-1991, art. 297.3 | Court considers medical and psychosocial assessments and gives an opportunity to be heard on merits and identity of representative, personally or through a representative when health requires. | `article297_3CourtProcessCompliant`, checked supported hearing and missing assessment. | `20221101` / `20221101` |
| CCQ-1991, art. 297.4 | Court fixes terms for exercise of powers and can order accounting to spouse, close relative, specially interested person, or failing such persons, Public Curator. | `article297_4CourtFixesExerciseTerms`, `article297_4AccountingRecipientAvailable`; checked Public Curator fallback. | `20221101` / `20221101` |
| CCQ-1991, art. 297.5 | Grounds and authorization particulars for loan, onerous alienation or security. | `article297_5PropertyTransactionConditions`, checked wish-based route and missing terms. | `20221101` / `20221101` |
| CCQ-1991, art. 297.6 | Adult's interest, rights, autonomy, wishes and preferences guide both decisions. Requires possible participation and prompt information. | `article297_6DecisionCompliant`, checked missing autonomy safeguard. | `20221101` / `20221101` |
| CCQ-1991, art. 297.7 | Injury requirement for annulment or reduction where adult acted alone despite requiring representation. | `article297_7InjuryConditionForRelief`, checked absence of injury. | `20221101` / `20221101` |
| CCQ-1991, art. 297.8 | Extension of minor-tutorship office and replacement rules with necessary adaptations. | `article297_8MinorTutorshipRuleExtends`, checked replacement and unrelated rules. | `20221101` / `20221101` |
| CCQ-1991, art. 297.9 | Ends on act completion, institution of tutorship or homologation of protection mandate. Written notice to adult and Public Curator upon completion. | `article297_9RepresentationEnds`, `article297_9CompletionNoticeCompliant`; checked homologation and incomplete notice. | `20221101` / `20221101` |

## Remaining work

Classify property and transactions, value interests for the $40,000 threshold, assess purpose, wishes and serious risk of injury, and validate the authorizer's terms. Establish incapacity and notice to contracting parties, select remedies, determine when the report route ends tutorship and how contestation affects it, and apply court procedure, contested replacement, notice and accounting rules. Assess the need for temporary representation for a specific act, court discretion and hearing arrangements, interests, rights, autonomy, preferences and injury. Determine adaptations of minor tutorship rules and actual completion or homologation. Historical effects of repealed provisions, version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:289)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:289)
· [Model](../../../QuebecLaw/Persons/AdultTutorshipEndingAndTemporaryRepresentation.lean)
· [Examples](../../../QuebecLaw/Persons/AdultTutorshipEndingAndTemporaryRepresentationExamples.lean)
