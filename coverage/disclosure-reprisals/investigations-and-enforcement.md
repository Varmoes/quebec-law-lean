# Investigations and enforcement

[Disclosure reprisals](README.md) · [Coverage home](../README.md)

Fourteen operative provisions have partial Lean models. The official bilingual XML and provision inventory supply the date and ID for each version.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| P-33.01, s. 18 | Post-mediation audit, investigation and recommendations, competing recourse bar and end duty, category-specific routing and authority. `publicProtectorMayInvestigateOrRecommend`, `publicProtectorMustEndInvestigation`, `permittedRecommendationRecipient`, `highestAdministrativeAuthority` | `20241201` / `20241201` | `269668` / `269636` | Resolve consent, recourse history, body categories and relevant circumstances. The model classifies recommendation recipients one at a time. |
| P-33.01, s. 19 | Written ministerial notice and discretionary reporting if measures remain unsatisfactory. `writtenMinisterialNoticeRequired`, `mayReportToAssembly` | `20241130` / `20241130` | `269669` / `269637` | Establish reasonable time, satisfaction and reporting form. |
| P-33.01, s. 20 | Protected reprisal, threats and attempts to identify a protected person as grounds for discipline. `mayDisciplineUpToDismissal` | `20241130` / `20241130` | `269670` / `269638` | Establish employment and motives, applicable section 3 conduct, and sanction. |
| P-33.01, s. 21 | Offence for section 3 contravention and fine by offender category. `section21Offence`, `reprisalFine` | `20241130` / `20241130` | `269671` / `269639` | Assess the section 3 offence elements and actual sanctions. |
| P-33.01, s. 22 | Obstruction, access refusal or document interference and fine by offender category. `section22Offence`, `obstructionFine` | `20241130` / `20241130` | `269672` / `269640` | Establish obligation, relevance, refusal and conduct. |
| P-33.01, s. 23 | Same offence through aiding or inducing by listed methods. `sameOffenceByParticipation` | `20241130` / `20241130` | `269673` / `269641` | Resolve causation, conduct and underlying offence. |
| P-33.01, s. 24 | Both fine bounds doubled for subsequent offence. `fineForOffence` | `20241130` / `20241130` | `269674` / `269642` | Establish the subsequent-offence classification. |
| P-33.01, s. 25 | Three-year knowledge period and seven-year outside limit. `penalProceedingWithinPrescription` | `20241130` / `20241130` | `269675` / `269643` | Resolve dates, applicable computation and commencement. |
| P-33.01, s. 26 | Duty to inform the public of protection. `publicInformationDutyMet` | `20241130` / `20241130` | `269676` / `269644` | Assess actual public communication and coverage. |
| P-33.01, s. 27 | Enumerated D-11.1 provisions apply with adaptations. `adaptedDisclosureRuleApplies` | `20241130` / `20241130` | `269677` / `269645` | Integrate referenced provisions and legal adaptations. |
| P-33.01, s. 28 | Application to the National Assembly depends on Office regulation. `appliesToNationalAssembly` | `20241130` / `20241130` | `269678` / `269646` | Determine the regulation, scope and conditions. |
| P-33.01, s. 29 | Deputy's annual integrity report contents and inclusion in the Public Protector activity report. `completeAnnualIntegrityReport` | `20241130` / `20241130` | `269679` / `269647` | Assemble data, distinguish settlements and discontinuances, and verify the section 17 cross-reference as published. |
| P-33.01, s. 30 | Ethics Commissioner handles complaints about Public Protector conduct under the listed adapted sections. `ethicsCommissionerProcessesComplaint`, `ethicsCommissionerAdaptsSection` | `20241130` / `20241130` | `269680` / `269648` | Specify process and necessary adaptations. |
| P-33.01, s. 31 | Conseil du trésor chair is minister responsible. `ministerResponsibleForAdministration` | `20241130` / `20241130` | `269681` / `269649` | Identify officeholder and applicable delegation. |

## Verification

[Lean model](../../QuebecLaw/DisclosureReprisals/InvestigationsAndEnforcement.lean) · [Checked examples](../../QuebecLaw/DisclosureReprisals/InvestigationsAndEnforcementExamples.lean)

Examples check the competing recourse bar, municipal recipient exception, special administrative authority, doubled fine ranges, the outside limitation period and adapted Ethics Commissioner sections. The model uses classified facts for external statutory duties, calendar limits and adjudicative findings. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/P-33.01#se:18) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/P-33.01#se:18)
