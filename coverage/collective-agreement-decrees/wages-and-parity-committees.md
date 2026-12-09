# Decree wages and parity committees

[Act respecting collective agreement decrees](README.md) · [Coverage home](../README.md)

Fifteen sections have partial Lean models and section 12.1 is repealed. Section 22 remains operative and contains two internal repeal markers. The dates and IDs are publisher metadata from the archived official bilingual XML.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| D-2, s. 12 | Decree wage floor and right to recover without annulment. `meetsDecreeWageFloor`, `decreeWageRecoverable` | `19990401` / `19990401` | `76399` / `76304` | Resolve decree coverage, stipulation or payment evidence and the bilingual difference described below. |
| D-2, s. 12.1 | Repealed.  | `20070608` / `20070608` | `76400` / `76305` | Historical versions are pending. |
| D-2, s. 13 | Validity of more favorable currency pay, compensation or benefits unless the decree forbids them. `favorableEmploymentTermValid` | `19990401` / `19990401` | `76401` / `76306` | Classify the contractual benefit, applicable decree and express prohibition. |
| D-2, s. 14 | Subcontract solidarity, six-month period, and three timely preservation events. `subcontractSolidarity` | `19990401` / `19990401` | `76402` / `76307` | Identify relevant parties, work completion, wage complaint, action, or section 28.1 notice. |
| D-2, s. 14.1 | Prior debt survives specified transitions, with former employer and successor solidarity. `legacyDebtPreservedAndSolidary` | `20160101` / `20160101` | `76403` / `76308` | Verify debt, timing, transaction and any judicial-sale exception. |
| D-2, s. 14.2 | Continuity of decree terms through enterprise transitions. `decreeConditionsContinue` | `19990401` / `19990401` | `76404` / `76309` | Identify applicable decree and transition. |
| D-2, s. 15 | Gazette publication bars listed challenges and establishes the general adoption-legality presumption. `listedDecreeChallengeBarred`, `decreeAdoptionLegalityPresumed` | `19991022` / `19991022` | `76405` / `76310` | Determine actual publication and the effect of the presumption in a disputed proceeding. |
| D-2, s. 16 | Default committee and its duties, or Government allocation to a consenting committee or CNESST. `authorizedSupervision`, `committeeDutiesSatisfied` | `20160101` / `20160101` | `76406` / `76311` | Establish applicable order, consent and actual oversight and information measures. |
| D-2, s. 17 | Minister may appoint up to four equal nominees of nonparty employers and employees. `ministerMayAddMembers` | `19990401` / `19990401` | `76407` / `76312` | Verify nominations, ministerial conditions and term. |
| D-2, s. 18 | Committee governance regulations, head office and name, and replacement by appointing party after one year. `requiredCommitteeRules`, `appointingPartyMayReplaceMember` | `19990401` / `19990401` | `76408` / `76313` | Review rules, appointment and anniversary. |
| D-2, s. 19 | Approval procedure, notice, legal presumption and amendment approval. `compliantInitialRuleApproval`, `committeeFormationEvidenceAndLegalityPresumption`, `committeeRuleAmendmentEffective` | `19991022` / `19991022` | `76409` / `76314` | Verify transmission, regulatory text and publication content and date. |
| D-2, s. 20 | Government regulation after consultation, operative on publication and displacing inconsistent rules. `mayMakeGeneralRules`, `generalRuleOperative`, `inconsistentCommitteeRuleInoperative` | `20111001` / `20111001` | `76410` / `76315` | Establish consultation, publication and inconsistency. |
| D-2, s. 21 | Consultation and Gazette notice of Government repeal. `mayRepealCommitteeRule`, `repealEffective` | `20111001` / `20111001` | `76411` / `76316` | Establish scope, prior force and publication date. |
| D-2, s. 22 | Operative committee powers and legal personality. Paragraph j and subparagraph i(1) are repealed. `committeeIsLegalPerson`, `mayExerciseEmployeeRecourse`, `wageViolationRecovery`, `mayEnterWorkplace`, `withinHalfPercent`, `unclaimedFundsMustBeTransferred`, `trainingMutualLevyAuthorized` | `20110613` / `20110613` | `76412` / `76317` | Resolve litigation procedure, proof exceptions, record fields, inspection and data protections, actual regulations, exact money and caps, and finance conditions. The model captures power categories and classified triggers. Detailed register/report contents, alternative levy payers, fee exemptions and claim procedure remain pending. |
| D-2, s. 23 | Minister reporting and document retention and access. `completeMinisterialReporting`, `compliantRecordAccess` | `19990401` / `19990401` | `76413` / `76318` | Verify submission, applicability, forms, maintained copies and regular office hours. |
| D-2, s. 23.1 | Ministerial document and information requests and response deadline. `ministerMayDemandInformationOrDocuments`, `compliantMinisterialResponse` | `19990401` / `19990401` | `76414` / `76319` | Determine the recipient role, relevance and response requirements. |

## Verification

[Decree wages and committee formation model](../../QuebecLaw/CollectiveAgreementDecrees/DecreeWagesAndCommittees.lean) · [Checked examples](../../QuebecLaw/CollectiveAgreementDecrees/DecreeWagesAndCommitteesExamples.lean)

[Committee powers and reporting model](../../QuebecLaw/CollectiveAgreementDecrees/CommitteePowers.lean) · [Checked examples](../../QuebecLaw/CollectiveAgreementDecrees/CommitteePowersExamples.lean)

In section 12, the French describes paying below the floor and the English describes stipulating a lower wage. The model admits either fact as a floor comparison and derives the outstanding amount from actual pay. Section 22 models exact proportional amounts in compatible integer units without selecting a rounding convention. Checked examples include the judicial-sale distinction, consent, appointment cap, a 15-day period, the 20 percent recovery, half-percent levy caps, and record access. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/D-2#se:12) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/D-2#se:12)
