# Family judgments, marriage opposition and probate

[Civil procedure](README.md) · [Coverage home](../README.md)

These provisions have partial, mechanically checked Lean models. Dates are publisher XML metadata.

| Provision | Modeled scope | Lean definitions and checked examples | Publisher date FR / EN |
|---|---|---|---|
| C-25.01, art. 450 | Clerk immediately records relevant information for support award or variation and sends judgment and statements to Revenue Minister. Confidential register information. | `article450SupportRegisterDuties`, `article450RegisterInformationConfidential`; checked promptness and confidentiality. | `20160101` / `20160101` |
| C-25.01, art. 451 | Deprivation or withdrawal service on authority holders and tutor, notice to competent youth protection director and intervention as of right. Restoration service and notice to prior parties. | `article451DeprivationOrWithdrawalProcedure`, `article451DirectorMayInterveneAsOfRight`, `article451RestorationProcedure`; checked notices and intervention. | `20220608` / `20220608` |
| C-25.01, art. 452 | Court may establish tutorship council even on own initiative for advice on authority holder designation or tutor appointment. | `article452CourtMayEstablishCouncilFor`, checked appointment route. | `20160101` / `20160101` |
| C-25.01, art. 453 | Ancillary applications decided with specified marriage or civil union judgments. Patrimonial issues decided together or later when justified. | `article453AncillaryApplicationsDecidedAtJudgment`, `article453PatrimonialDeterminationTimingCompliant`; checked ancillary and justified later patrimonial ruling. | `20160101` / `20160101` |
| C-25.01, art. 454 | On homologation of agreement or draft, court may amend for child or spouse interests, postpone until revision, or deny with proceeding continuing. | `article454IdentifiedResponseAvailable`, checked amendment ground and denial route. | `20160101` / `20160101` |
| C-25.01, art. 455 | Civil status judgments ordering drawing up or correction of act or alteration of register specify entries and bind registrar. | `article455RequiredEntriesSpecified`, `article455BindingOnRegistrar`; checked both. | `20160101` / `20160101` |
| C-25.01, art. 456 | Clerk notices to civil status and movable rights registrars, Retraite Québec and relevant depositaries. Depositary gives consultation notice and access details for judgment. | `article456ClerkNoticesCompliant`, `article456DepositaryDisclosureCompliant`; checked omitted Retraite Québec and omitted access details. | `20231024` / `20231024` |
| C-25.01, art. 456.1 | Minor adoption judgment to competent youth protection director, and Health and Social Services Minister if child or adopter domiciled outside Québec, with article 573.1 certificate where applicable. | `article456_1AdoptionNoticeCompliant`, checked domestic and external-domicile routes. | `20170616` / `20170616` |
| C-25.01, art. 456.2 | Filiation judgment involving surrogacy birth parent domiciled outside Québec notified to Health and Social Services Minister. | `article456_2HealthMinisterNoticeRequired`, checked external domicile. | `20240606` / `20240606` |
| C-25.01, art. 457 | Revision judgment on support, custody or provisional measure sent to initial district's clerk if districts differ. | `article457InitialDistrictClerkMustReceive`, checked same-district exclusion. | `20160101` / `20160101` |
| C-25.01, art. 457.1 | Final filiation judgment in domestic surrogacy and information filed under article 431.0.3 sent to Employment and Social Solidarity Minister for article 542.10 register. | `article457_1JudgmentTransmissionRequired`, `article457_1TransmissionCompliant`; checked finality and accompanying information. | `20250606` / `20250606` |
| C-25.01, art. 458 | Five-day opposition notices, early hearing for non-abusive opposition and stay on admission. Default certificate permits solemnization once notified. Discretionary damages after dismissal on application and for reprisals on opposer's application. | `article458OppositionNoticeCompliant`, `article458CourtMustAdmitAndSetEarlyHearing`, `article458SolemnizationStayed`, `article458PartyMayObtainDefaultCertificate`, `article458OfficiantMayProceedAfterDefault`, `article458CourtMayAwardOrHearDamagesOnDismissal`, `article458CourtMayAwardReprisalDamages`; checked timing, stay, default and damages. | `20160608` / `20160608` |
| C-25.01, art. 459 | Special clerk can exempt general notice if impractical or too costly and name recipients for applicant or notary to notify. | `article459SpecialClerkMayExemptAndDesignateRecipients`, checked qualifying ground. | `20160101` / `20160101` |
| C-25.01, art. 460 | Special clerk may order third-party holder of original will to file at court office or deliver to designated notary for examination. | `article460SpecialClerkMayOrderDestination`, checked notary route. | `20160101` / `20160101` |
| C-25.01, art. 461 | Court probated will deposited at court office. Notarial will attached to probate minutes in notary records. Different certified copy packages on interested person's request. | `article461RecordLocation`, `article461CopiesOnRequest`; checked notarial custody and court copy package. | `20160101` / `20160101` |
| C-25.01, art. 462 | Interested person may challenge probated will if no prior opposition or if arguments previously unavailable. | `article462SubsequentContestAvailable`, checked prior opposition with no new grounds. | `20160101` / `20160101` |
| C-25.01, art. 463 | Interested person can seek foreign-use letters verifying heir, particular legatee or liquidator capacity. Certify opening, liquidator and intestate proportions or only or last will and revocation of earlier wills where applicable. | `article463MayRequestLetters`, `article463LettersContentsCompliant`; checked capacity and missing revocation certification. | `20160101` / `20160101` |
| C-25.01, art. 464 | Notice of letters application to known liquidator and all known Québec-resident heirs and particular legatees. | `article464VerificationNoticeCompliant`, checked known and unknown liquidator cases. | `20160101` / `20160101` |

## Remaining work

Identify the judgment type, interested persons and competent officials, prove notices and service, and integrate procedural and substantive family rules. Establish confidentiality and actual register requirements, finality, relevant domicile, accompanying records and court practice. Determine oppositions, default procedures and damages, and integrate probate, succession status and foreign verification requirements. Version applicability and legal review remain pending.

[Official French text](https://www.legisquebec.gouv.qc.ca/fr/document/lc/C-25.01#se:450)
· [Official English text](https://www.legisquebec.gouv.qc.ca/en/document/cs/C-25.01#se:450)
· [Model](../../QuebecLaw/CivilProcedure/FamilyJudgmentsAndProbate.lean)
· [Examples](../../QuebecLaw/CivilProcedure/FamilyJudgmentsAndProbateExamples.lean)
