# Recourses and penalties

[Construction labour](README.md) · [Coverage home](../README.md)

Seventeen operative provisions have partial Lean models, and section 109.2 is repealed. The dates and IDs come from the archived bilingual XML.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| R-20, s. 109 | D-2 sections 40–50 apply with adaptation and employer qualifier removed in four sections. `collectiveAgreementDecreesSectionApplies`, `omitProfessionalEmployerQualifier` | `19990401` / `19990401` | `31881` / `31515` | Resolve inserted reference scope and integrate the adapted D-2 provisions. |
| R-20, s. 109.1 | Three years from prosecutor knowledge and seven-year outside limit. `penalProceedingWithinPrescription` | `20180620` / `20180620` | `31882` / `31516` | Establish offence and knowledge dates and apply calendar rules. |
| R-20, s. 109.2 | Repealed.  | `19990401` / `19990401` | `31883` / `31517` | Historical versions are pending. |
| R-20, s. 110 | Association standing independent of assignment proof. `employeeAssociationMayExerciseRecourse` | `20051213` / `20051213` | `31884` / `31518` | Resolve employee representation and substantive labour provisions. |
| R-20, s. 111 | Six-month prescription from accrual and interruption by grievance procedure. `awardRecourseWithinPrescription`, `awardPrescriptionInterrupted` | `20111202` / `20111202` | `31885` / `31519` | Establish accrual and legal consequences of interruptions. |
| R-20, s. 111.1 | Section 7.4.1 breach and separate natural and legal person daily fines. `suspensionOffenceFine` | `20240528` / `20240528` | `31886` / `31520` | Establish contravention, status and chargeable days. |
| R-20, s. 112 | Section 42.3 negotiation failure and daily fine. `negotiationOffence`, `negotiationFine` | `20250901` / `20250901` | `31887` / `31521` | Establish bargaining obligation and duration. |
| R-20, s. 113 | Unlawful strike, slowdown or lockout involvement and role-specific daily fines. `unlawfulIndustrialActionOffence`, `unlawfulIndustrialActionFine` | `20240528` / `20240528` | `31888` / `31522` | Establish legality, role and duration. |
| R-20, s. 113.1 | Intimidation or threat reasonably likely to disrupt a job site and daily fine. `jobSiteIntimidationOffence`, `jobSiteIntimidationFine` | `20240528` / `20240528` | `31928` / `31562` | Establish conduct, reasonable likelihood and duration. |
| R-20, s. 113.2 | Workforce management compulsion, prevention or imposition and fine. `workforceManagementInterferenceOffence`, `workforceManagementFine` | `20240528` / `20240528` | `31956` / `31590` | Integrate section 101 and classify the decision and conduct. |
| R-20, s. 113.3 | Required, imposed, made or received, assisted or encouraged unreported or noncontractual benefit payment. `improperCompensationOffence`, `improperCompensationFine` | `20240528` / `20240528` | `235662` / `235671` | Resolve monthly report, payment and collective agreement. |
| R-20, s. 113.4 | Inferior conditions as consideration for hiring and fine. `inferiorHiringTermsOffence`, `inferiorHiringTermsFine` | `20240528` / `20240528` | `235663` / `235672` | Establish baseline standards and hiring nexus. |
| R-20, s. 114 | Prohibited principal-assessment spending and fine. `prohibitedAssessmentExpenditure`, `prohibitedAssessmentFine` | `20261002` / `20261002` | `31889` / `31523` | Resolve spender identity, funding source, covered activity and applicable historical version. |
| R-20, s. 115 | Benefit transfers or attempts involving the listed employer and union roles. `prohibitedBenefitOffence`, `prohibitedBenefitFine` | `20240528` / `20240528` | `31890` / `31524` | Classify roles, transaction and functions nexus. |
| R-20, s. 115.1 | Four declaration, notice, steward or association grounds and role-specific daily fines. `stewardOffence`, `stewardOffenceFine` | `20240528` / `20240528` | `31927` / `31561` | Integrate sections 86 and 86.1 and classify status, conduct and duration. |
| R-20, s. 116 | Section 88(a) or (b) contravention and daily fine. `section116Offence`, `section116Fine` | `20240528` / `20240528` | `31891` / `31525` | Determine underlying contravention and chargeable days. |
| R-20, s. 117 | Section 26 contravention and daily minimum. `section117Offence`, `section117Fine` | `20240528` / `20240528` | `31892` / `31526` | Determine underlying contravention, chargeable days and any other applicable penalty rules. |
| R-20, s. 118 | Attempt, aid or incitement and underlying penalty. `derivativeOffence`, `derivativeOffenceFine` | `19990401` / `19990401` | `31893` / `31527` | Resolve the underlying offence, conduct and general sentencing rules. |

## Verification

[Lean model](../../QuebecLaw/ConstructionLabour/RecoursesAndPenalties.lean) · [Checked examples](../../QuebecLaw/ConstructionLabour/RecoursesAndPenaltiesExamples.lean)

Examples check the qualifier exclusion, dual prescription periods, standing, penalty classifications, hiring conditions, the daily minimum, and inheritance of the penalty. The model records statutory amounts for a single offence or each chargeable day or part of a day. Calendar computation, counting chargeable days, general sentencing rules and legal review are pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-20#se:109) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-20#se:109)
