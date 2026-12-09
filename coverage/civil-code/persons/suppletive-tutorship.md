# Suppletive tutorship of minors

[Persons](README.md) · [Coverage home](../../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| CCQ-1991, art. 199.1 | Parent may designate a tutor for a minor to delegate or share both offices in case of inability to assume them fully or disengagement. Eligible candidates include parental spouse, child's ascendant, collateral relative through third degree, spouse of the ascendant or qualifying relative, and foster family member. | `article199_1ParentMayDesignate`, checked third-degree relative and spouse of fourth-degree relative. | `20220608` / `20220608` |
| CCQ-1991, art. 199.2 | Court authorization on parent application, or application by eligible custodian in fact or law when parents cannot express wishes. | `article199_2ApplicationRoute`, `article199_2DesignationAuthorized`; checked custodial application and missing parental inability. | `20220608` / `20220608` |
| CCQ-1991, art. 199.3 | Parent consent, discretionary authorization if consent cannot be obtained or refusal is unjustified by the child's interest, and the bar from justified refusal. | `article199_3EffectOfConsent`, checked discretion without consent and justified refusal. | `20220608` / `20220608` |
| CCQ-1991, art. 199.4 | Consent from age 10 unless unable to express will. Judicial override of refusal only below age 14. | `article199_4ChildConsentCondition`, checked both age boundaries and inability to express will. | `20170616` / `20170616` |
| CCQ-1991, art. 199.5 | Interested-person contest of delegation, sharing or designation. Substituting for a parent-designated tutor requires parental consent unless parents cannot express their will. | `article199_5MayContest`, `article199_5ParentalSubstitutionCondition`; checked contest, lack of consent, and incapacity exception. | `20220608` / `20220608` |
| CCQ-1991, art. 199.6 | Suspension of both offices of the affected parent unable to assume them fully upon designation. | `article199_6ParentsOfficesSuspended`, checked affected and able parent. | `20220608` / `20220608` |
| CCQ-1991, art. 199.7 | Parent rules on tutorship and parental authority apply to suppletive tutor with necessary adaptations, except dative appointment and loss of parental authority. | `article199_7ExtendsWithNecessaryModifications`, checked ordinary rule and both exceptions. | `20220608` / `20220608` |
| CCQ-1991, art. 199.8 | Judicial reinstatement in both offices on new facts, on application by parent, tutor, or child aged at least 10. | `article199_8CourtMayReinstate`, checked ages 9 and 10 and absence of new facts. | `20220608` / `20220608` |
| CCQ-1991, art. 199.9 | Office ends when dative tutorship rules begin to apply, subject to chapter exceptions. Application to be relieved requires notice to one or both parents and child from age 10. | `article199_9OfficeCeases`, `article199_9TutorMayApplyForRelief`; checked chapter exception and notice age boundary. | `20220608` / `20220608` |
| CCQ-1991, art. 199.10 | Substitution of compatible Québec Indigenous custom, with articles 199.6 and 199.7 preserved. Child or tutor may apply. Qualifying authority designated by community or nation, domiciled in Québec, and not party to tutorship; child-side authority required for different nations. Certificate follows findings of conformity with custom, valid consents, child in tutor's care and child's interest. | `article199_10CustomMaySubstitute`, `article199_10OrdinaryRuleApplies`, `article199_10AuthorityQualified`, `article199_10CertificateConditions`; checked compatibility, preserved articles, different-nation rule, conflict exclusion and consent verification. | `20180616` / `20180616` |

## Remaining work

Establish the parents' and child's circumstances, relationship degrees, custody, proper applicant, capacity and valid consent, and how conflicting parental positions are resolved. Assess the child's interest, any opposition, judicial discretion and procedural requirements. Determine necessary adaptations of other provisions, chapter exceptions and the effect of court orders. Establish the applicable Indigenous custom with the relevant community or nation, its required consents and attestation procedures, and competent authority and membership on actual facts. The Lean model accepts classifications under the applicable custom and does not codify any community's custom. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/CCQ-1991#se:199_1)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/CCQ-1991#se:199_1)
· [Model](../../../QuebecLaw/Persons/SuppletiveTutorship.lean)
· [Examples](../../../QuebecLaw/Persons/SuppletiveTutorshipExamples.lean)
