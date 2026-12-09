# Tribunal member tenure and compensation

[Act respecting administrative justice](README.md) · [Coverage home](../README.md)

Fourteen operative sections have partial Lean models, and sections 46–50 are repealed. The official archived bilingual XML and provision inventory supply the source dates and IDs.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| J-3, s. 43 | Executive Council register of persons declared apt. `registerEntryRequired` | `19990401` / `19990401` | `25585` / `25360` | Verify declarations and registration. |
| J-3, s. 44 | Eighteen-month default and regulated override. `aptitudeValidityMonths` | `19990401` / `19990401` | `25586` / `25361` | Compute dates and identify applicable regulation. |
| J-3, s. 45 | Government-controlled remuneration and reimbursement of duty expenses. `selectionCommitteeRemunerationPermitted`, `selectionCommitteeReimbursementEntitled` | `19990401` / `19990401` | `25587` / `25362` | Determine applicable expenses, terms and limits. |
| J-3, s. 46 | Repealed in the archived consolidation.  | `20060101` / `20060101` | `25588` / `25363` | Historical versions are pending. |
| J-3, s. 47 | Repealed in the archived consolidation.  | `20060101` / `20060101` | `25589` / `25364` | Historical versions are pending. |
| J-3, s. 48 | Repealed in the archived consolidation.  | `20060101` / `20060101` | `25590` / `25365` | Historical versions are pending. |
| J-3, s. 49 | Repealed in the archived consolidation.  | `20060101` / `20060101` | `25591` / `25366` | Historical versions are pending. |
| J-3, s. 50 | Repealed in the archived consolidation.  | `20060101` / `20060101` | `25592` / `25367` | Historical versions are pending. |
| J-3, s. 51 | Exhaustive grounds for terminating a member's appointment. `terminationPermitted` | `20060101` / `20060101` | `25593` / `25368` | Classify retirement, compliant resignation, dismissal and removal. |
| J-3, s. 52 | Reasonable written notice to the Minister with copy to the Tribunal President. `resignationNoticeCompliant` | `19990401` / `19990401` | `25594` / `25369` | Establish timing, contents and transmission. |
| J-3, s. 53 | Dismissal or period of suspension following Council recommendation and inquiry. `disciplinaryDismissalPermitted`, `disciplinarySuspensionPermitted` | `19990401` / `19990401` | `25595` / `25370` | Establish section 182 complaint, recommendations, period and remuneration decision. |
| J-3, s. 54 | Qualification loss or established permanent disability preventing satisfactory duties. `permanentDisabilityGroundEstablished`, `nonDisciplinaryRemovalPermitted` | `19990401` / `19990401` | `25596` / `25371` | Determine legal qualifications, inquiry request, finding and Government opinion. |
| J-3, s. 55 | Retired or resigned member may conclude already-started undecided cases with authorization. `mayConcludeCaseAsSupernumerary` | `20060101` / `20060101` | `25597` / `25372` | Establish actual timing, hearing status and presidential determination. |
| J-3, s. 56 | Remuneration and expense regulations, optional conditions, permitted variation and effective day. `includesRequiredRemunerationRules`, `mayRegulateOtherTerms`, `permittedVariationBasis`, `regulationEffectiveDayAfterPublication` | `20020613` / `20020613` | `25598` / `25373` | Identify regulations, concrete pay scales, exceptions and dates. |
| J-3, s. 57 | Government fixes terms under regulations. `fixedTermsComplyWithSection57` | `19990401` / `19990401` | `25599` / `25374` | Verify terms and consistency with applicable regulations. |
| J-3, s. 58 | Pension offset exception and cessation of administrative supplement. `fixedOrdinaryRemunerationReductionPermitted`, `administrativeSupplementCeases` | `20060101` / `20060101` | `25600` / `25375` | Verify pension payment, reduction basis and end of administrative office. |
| J-3, s. 59 | Listed pension statutes for full-time members. `fullTimeMemberPensionGovernedBy` | `20020614` / `20020614` | `25601` / `25376` | Resolve which pension scheme governs. |
| J-3, s. 60 | Public servant status ends on appointment to the Tribunal. `publicServiceStatusCeases` | `20060101` / `20060101` | `25602` / `25377` | Determine prior status and appointment. |
| J-3, s. 61 | Advocate or notary members designated for leadership and division assignments in the appointment instrument. `leadershipDesignationPermitted`, `vicePresidentAssignmentCompliant` | `19990401` / `19990401` | `25603` / `25378` | Establish actual designations, number of vice-presidents and assigned divisions. |

## Verification

[Lean model](../../QuebecLaw/AdministrativeJustice/TribunalMemberTenureAndCompensation.lean) · [Checked examples](../../QuebecLaw/AdministrativeJustice/TribunalMemberTenureAndCompensationExamples.lean)

Examples cover aptitude validity, termination and discipline, supernumerary limits, regulation effective dates, remuneration reductions and officer eligibility. The model uses classified employment and procedural facts and relative periods. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/J-3#se:43) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/J-3#se:43)
