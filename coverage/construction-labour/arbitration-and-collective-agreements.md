# Arbitration and collective agreements

[Construction labour](README.md) · [Coverage home](../README.md)

Seventeen operative provisions have partial Lean models. Sections 49 and 51 are repealed and section 54.1 is replaced. Provision dates and IDs come from the archived official bilingual XML.

| Provision | Modeled scope and Lean declarations | Publisher date FR / EN | XML IDs FR / EN | Remaining work |
| --- | --- | --- | --- | --- |
| R-20, s. 45 | Written referral, council composition, employer assent routes and ministerial gap-filling. `validArbitrationAgreement`, `ministerMaySetArbitrationTerm` | `20111202` / `20111202` | `31765` / `31399` | Verify mandates, representativeness, fees and notices. |
| R-20, s. 45.0.1 | Discretionary attempt at full or partial settlement. `mayAttemptSettlement` | `19990401` / `19990401` | `31766` / `31400` | Determine scope and exercise of discretion. |
| R-20, s. 45.0.2 | Majority including the chair. `councilDecisionSupported` | `19990401` / `19990401` | `31767` / `31401` | Verify membership and votes. |
| R-20, s. 45.0.3 | Labour Code application and three copies of the award and schedules. `labourCodeReferenceApplies`, `copiesOfAwardAndSchedulesCompliant` | `20070401` / `20070401` | `31768` / `31402` | Integrate the adapted cross-references and verify delivery. |
| R-20, s. 45.1 | Exclusive jurisdiction over unresolved matters and use of the mediator report. `arbitratorHasExclusiveJurisdiction`, `compliantDecisionBasis` | `19990401` / `19990401` | `31769` / `31403` | Resolve prior settlement and adequacy of report basis. |
| R-20, s. 45.2 | Recording agreed terms, compatibility adaptations and clause-by-clause final offers. `mustRecordAgreedStipulation`, `agreedStipulationAmendmentPermitted`, `bestFinalOfferClauseByClauseRequired` | `19990401` / `19990401` | `31770` / `31404` | Resolve terms, necessity and procedure. |
| R-20, s. 45.3 | No retroactive award. `awardTimingPermitted` | `19990401` / `19990401` | `31771` / `31405` | Establish effective and award dates. |
| R-20, s. 45.4 | Mediation, ballots, thresholds, sector coverage, notice and prohibitions. `strikeAuthorized`, `lockoutAuthorized`, `filingStartsSectorAction` | `20250901` / `20250901` | `31772` / `31406` | Reconcile the official wording differences below and establish ballot and notice facts. |
| R-20, s. 46 | Sector-wide terms, single agreement subject to Chapter VI.1 and absolute nullity. `compliantSectorAgreementScope`, `agreementAbsolutelyNull` | `19991022` / `19991022` | `31773` / `31407` | Identify exceptions and defects. |
| R-20, s. 47 | Sector application, April 30 four-year expiry cycle, and deemed expiry. `appliesToWholeSector`, `scheduledExpiryYear`, `april30ExpiryDeemedForSpecifiedProvisions` | `20130430` / `20130430` | `31774` / `31408` | Resolve sector, negotiations and cross-reference applicability. |
| R-20, s. 48 | Filing and publication, fallback, distribution and retroactive effect, including amendments. `countedFilingRequirementsMet`, `representativeMayFileAndPublish`, `requiredAgreementDistributionComplete`, `operativeAgreementCoversFrom` | `20250901` / `20250901` | `31775` / `31409` | Establish documents, dates, amendment histories and actual publication. |
| R-20, s. 48.1 | Certified Commission copy evidence and weight. `commissionCopyAdmissibleWithOriginalWeight` | `19990401` / `20070401` | `31776` / `31410` | Establish certification and source copy. Publisher dates differ by language. |
| R-20, s. 49 | Repealed.  | `19990401` / `19990401` | `31777` / `31411` | Historical versions are pending. |
| R-20, s. 50 | Executable clauses for employers and employees performing or causing covered work. `clausesExecutableAgainstPerson` | `19990401` / `19990401` | `31778` / `31412` | Resolve sector, persons, filing and dates. |
| R-20, s. 51 | Repealed.  | `19990401` / `19990401` | `31779` / `31413` | Historical versions are pending. |
| R-20, s. 52 | Filing-based presumption of proper making. `agreementPresumedMadeAsPrescribed` | `19990401` / `19991022` | `31780` / `31414` | Verify filing and contested effects. |
| R-20, s. 53 | Compliant filing renders all clauses obligatory. `allAgreementClausesObligatory` | `19990401` / `19990401` | `31781` / `31415` | Determine applicable clauses and enforcement. |
| R-20, s. 53.1 | Interim job-site assignment compliance pending Tribunal disposition. `committeeAssignmentBindingNow` | `20160101` / `20160101` | `31926` / `31560` | Identify committee, site, affected persons and decision. |
| R-20, s. 54 | Wage solidarity across subcontract chains, licence-specific six-month extinction and extension to clients. `subcontractWageSolidarity`, `clientWageSolidarity` | `19990401` / `19990401` | `31782` / `31416` | Verify wages, chain, licences, dates and preservation events. |
| R-20, s. 54.1 | Replaced.  | `19990401` / `19990401` | `31783` / `31417` | Historical replacement history is pending. |

## Verification

[Lean model](../../QuebecLaw/ConstructionLabour/ArbitrationAndCollectiveAgreements.lean) · [Checked examples](../../QuebecLaw/ConstructionLabour/ArbitrationAndCollectiveAgreementsExamples.lean)

Section 45.4's first paragraph sets a 90-day mediation period in both languages. The next paragraph in French refers to that expiry and to representativeness above 50%. The English next paragraph refers to 21 days in the first paragraph and to representativeness of 50% or more. The model preserves the common 90-day condition, exposes a separate classified English timing condition for the 21-day reference, and checks both threshold readings. Its result is conditional on the selected reading. The start point of the English 21-day reference and both language differences remain pending legal reconciliation.

Other examples check the chair's vote, solo-arbitrator cross-reference, expiry cycle, filing and retroactivity, job-site compliance and wage solidarity. Legal review is pending.

[Official French consolidation](https://www.legisquebec.gouv.qc.ca/fr/document/lc/R-20#se:45) · [Official English consolidation](https://www.legisquebec.gouv.qc.ca/en/document/cs/R-20#se:45)
