# Evidence, decisions, and membership

[Administrative Labour Tribunal](README.md) · [Coverage home](../README.md)

Twenty sections have partial Lean models. No inserted, repealed, or omitted section appears in this range in the archived bilingual XML. Dates are the section-level publisher markers.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | Remaining work |
| --- | --- | --- | --- |
| T-15.1, s. 39 | Manner prescribed for witnesses and documents. `compliantPresentationOfEvidence` | `20160101` / `20160101` | Resolve the particular evidence and procedure rules. |
| T-15.1, s. 40 | Superior Court witness indemnity standard, expenses, payor, OHS and salaried-witness exceptions. `witnessIndemnityPayer`, `witnessExpensesReimbursable` | `20160101` / `20160101` | Establish summons and salary facts and compute the amount. |
| T-15.1, s. 41 | Visit, qualified designated appraisal, and access facilitation. `mayVisitPremises`, `mayOrderExpertAppraisal`, `mustFacilitatePremisesAccess` | `20160101` / `20160101` | Establish title, occupancy, qualification and the scope of a visit. |
| T-15.1, s. 42 | Successor continuance with consent, continued panels, prior testimony record, and supplemental evidence. `successorMayContinue`, `remainingMembersContinue`, `mayUsePriorTestimonialRecord` | `20160101` / `20160101` | Resolve record types, consent and sufficiency. |
| T-15.1, s. 43 | Procedure for a lacuna must comply with the Act and evidentiary rules. `mayFillProceduralGap` | `20160101` / `20160101` | Assess applicability and compatibility. |
| T-15.1, s. 44 | Decision-maker, majority and referral of equally divided issues continued by two members. `hearingMemberDecides`, `panelMajority`, `mustReferTiedIssue` | `20160101` / `20160101` | Identify designated decision-maker and consent and record sufficiency through the shared testimony predicates. |
| T-15.1, s. 45 | Three months from advisement, additional nine-month OHS filing clock, and presidential extension. `compliantDefaultDecisionTiming`, `mayExtendDecisionDeadline` | `20160101` / `20160101` | Resolve special statutory rules, calendar computation and actual extension terms. |
| T-15.1, s. 46 | Effect of lateness and presidential removal after considering parties. `delayAloneRemovesAuthorityOrInvalidates`, `presidentMayRemoveMemberForDelay` | `20160101` / `20160101` | Establish applicable deadline, request and considerations. |
| T-15.1, s. 47 | Clear communication, written and reasoned signed termination decisions, interested party and OHS CNESST notification. `compliantCommunication` | `20160101` / `20160101` | Determine termination, notice recipients and form. |
| T-15.1, s. 48 | Original decision-maker or designated matching-role substitute may correct clerical mistakes. `mayCorrectClericalError` | `20160101` / `20160101` | Distinguish clerical and substantive mistakes and establish any record correction. |
| T-15.1, s. 49 | Three review grounds and original-member exclusion for invalidating defects. `mayReviewOrRevoke` | `20160101` / `20160101` | Assess newly discovered facts, sufficiency of reasons, and defects. |
| T-15.1, s. 50 | Reasonable-time motion, content, copy, written-response deadlines, and record-based default. `compliantReviewMotion`, `reviewResponseDeadline`, `reviewProceedsOnRecord` | `20160101` / `20160101` | Derive the proper clock start, reasonableness, section 17 exceptions and required information. |
| T-15.1, s. 51 | Immediate compliance, notice, Superior Court filing, special contempt grounds, sanction caps and reimposition. `decisionEnforceable`, `forcedExecutionCommenced`, `specialContemptRuleApplies` | `20160101` / `20160101` | Resolve receipt, designation and knowledge, competent court, C.C.P. 53–54 procedure, and actual sanctions. |
| T-15.1, s. 52 | Knowledge and at least ten years of relevant experience. `meetsStatutoryMemberQualifications` | `20160101` / `20160101` | Assess knowledge and relevance of experience. |
| T-15.1, s. 53 | Declaration of qualification and six required recruitment regulation topics. `maySelectMember`, `requiredRecruitmentRegulationContents` | `20160101` / `20160101` | Integrate the regulation and concrete selection evidence. |
| T-15.1, s. 54 | Register of qualified persons at the Ministère du Conseil exécutif. `mustRecordQualifiedPerson` | `20160101` / `20160101` | Establish declarations and registry entries. |
| T-15.1, s. 55 | Default 18-month qualification and regulatory alternative. `qualificationValidityMonths` | `20160101` / `20160101` | Integrate regulations and dates. |
| T-15.1, s. 56 | Government conditions for remuneration and separate reimbursement of function-related expenses. `committeeRemunerationAllowed`, `committeeExpensesReimbursable` | `20160101` / `20160101` | Determine allowances, actual expenses and government limits. |
| T-15.1, s. 57 | Five-year appointment and fixed shorter term stated in the instrument for serious reasons or special circumstances. `appointmentTermAllowed` | `20160101` / `20160101` | Classify the reasons, circumstances and instrument. |
| T-15.1, s. 58 | Five-year renewal under section 59, three-month contrary notices, and fixed shorter terms. `renewalBlocked`, `renewalTermAllowed` | `20160101` / `20160101` | Integrate section 59 and establish authority, notice, dates and renewal instrument. |

## Verification

[Lean model](../../QuebecLaw/AdministrativeLabourTribunal/DecisionsAndMembership.lean) · [Checked examples](../../QuebecLaw/AdministrativeLabourTribunal/DecisionsAndMembershipExamples.lean)

The examples exercise witness compensation, majority and deadline boundaries, panel exclusions for review, contempt scope, and membership periods. The model uses classified legal facts and relative time units. Legal review remains pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/T-15.1#se:39) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/T-15.1#se:39)
