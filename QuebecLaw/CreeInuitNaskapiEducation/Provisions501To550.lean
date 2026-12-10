namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions501To550

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- I-14, s. 431.6. Regular public transit exception from §431.5. -/
def regularTransitExclusion (includedInRegularService operatorIsPublicSystemOrPermitHolder : Prop) : Prop :=
  includedInRegularService ∧ operatorIsPublicSystemOrPermitHolder

/-- I-14, s. 431.7. Regional board may pay the whole or part of a user's bus fare regardless of contracting status. -/
def directFarePayment (regionalBoard paysOwnUser coversWholeOrPartOfFare : Prop) : Prop :=
  regionalBoard ∧ paysOwnUser ∧ coversWholeOrPartOfFare

/-- I-14, s. 431.8. Compliant advisory committee before regional board organizes school transport. -/
def bussingCommitteePrerequisite (establishedBeforeOrganizing compositionPowersAndProceduresConform : Prop) : Prop :=
  establishedBeforeOrganizing ∧ compositionPowersAndProceduresConform

/-- I-14, s. 431.9. Board classes eligible for transport subsidies. -/
def subsidyEligibility (isRegionalBoard authorizedSchoolBoardUnder195 : Prop) : Prop :=
  isRegionalBoard ∨ authorizedSchoolBoardUnder195

/-- I-14, s. 431.10. Publication or later date fixed in regulation under §431.4 or §431.8. -/
def bussingRegulationCommencement (publishedOn appliesOn : Nat) (laterFixedDate : Option Nat) : Prop :=
  publishedOn ≤ appliesOn ∧ ∀ date, laterFixedDate = some date → date ≤ appliesOn

/-- I-14, s. 432. All member boards' request and five-commissioner floor for ministerial reduction. -/
def ministerialCouncilReduction (allMemberBoardsRequest : Prop) (commissionersPerBoard : Nat) : Prop :=
  allMemberBoardsRequest ∧ 5 ≤ commissionersPerBoard

/-- I-14, s. 433. Section 432(2) decision takes effect upon expiry of 30 days after Gazette notice. -/
def reductionDecisionInForce (daysSinceGazetteNotice : Nat) : Prop :=
  30 ≤ daysSinceGazetteNotice

/-- I-14, s. 434. Member-board unanimity to seek revision after the initial period. -/
def revisionRequest (initialPeriodElapsed allMemberBoardsRequest : Prop) : Prop :=
  initialPeriodElapsed ∧ allMemberBoardsRequest

/-- I-14, s. 435. Local term and regional continuity until successor's oath for incumbent commissioner. -/
def regionalCommissionerContinues (stillLocalCommissioner successorSworn : Prop) : Prop :=
  stillLocalCommissioner ∨ ¬ successorSworn

/-- I-14, s. 436. Annual regional officers and executive committee election deadline. -/
def regionalAnnualElectionTiming (daysAfterThirdSundayOfNovember : Nat) : Prop :=
  daysAfterThirdSundayOfNovember ≤ 30

/-- I-14, s. 437. Application with adaptations of chair and secretary-treasurer rules. -/
def regionalOfficerRules (hasAnalogousRegionalRole necessaryAdaptationsApplied : Prop) : Prop :=
  hasAnalogousRegionalRole ∧ necessaryAdaptationsApplied

/-- I-14, s. 438. Auditor and report rules extend with necessary adaptations. -/
def regionalAuditorRules (schoolBoardAuditorOrReportRule adaptedToRegionalBoard : Prop) : Prop :=
  schoolBoardAuditorOrReportRule ∧ adaptedToRegionalBoard

/-- I-14, s. 439. Exact list of incorporated provisions. -/
def regionalCrossReferencedSection (sectionNumber : String) : Prop :=
  sectionNumber ∈ ["339", "339.1", "339.3", "339.4", "339.5", "339.6"]

/-- I-14, s. 440. Deduct subsidies from regional transport charge allocated to other boards. -/
def costBussingNetOfSubsidy (allocatedCost subsidy contribution : Nat) : Prop :=
  subsidy ≤ allocatedCost ∧ contribution = allocatedCost - subsidy

/-- I-14, s. 440.1. College or private institution bears school transport service cost less subsidy. -/
def institutionBussingNetOfSubsidy (isGeneralVocationalCollegeOrPrivateInstitution : Prop) (serviceCost subsidy contribution : Nat) : Prop :=
  isGeneralVocationalCollegeOrPrivateInstitution ∧ subsidy ≤ serviceCost ∧ contribution = serviceCost - subsidy

/-- I-14, s. 441. Incorporation of school taxation and valuation rules with adaptations. -/
def regionalSchoolTaxRules (withinReferencedTaxRules adaptedToRegionalBoard : Prop) : Prop :=
  withinReferencedTaxRules ∧ adaptedToRegionalBoard

/-- I-14, s. 442. Collection by another triggers §367 in place of §443(1). -/
def collectionThroughOther (memberSchoolBoard causesTaxToBeCollected : Prop) : Prop :=
  memberSchoolBoard ∧ causesTaxToBeCollected

/-- I-14, s. 443. Tax remittance no later than the fifteenth day of the following month. -/
def monthlyTaxRemittanceTiming (madeInCollectionMonth madeInFollowingMonth : Prop) (dayOfRemittance : Nat) : Prop :=
  madeInCollectionMonth ∨ (madeInFollowingMonth ∧ dayOfRemittance ≤ 15)

/-- I-14, s. 445. Special notice by the secretary-treasurer with seven clear days. -/
def regionalMeetingNotice (specialNoticeFromSecretaryTreasurer : Prop) (clearDays : Nat) : Prop :=
  specialNoticeFromSecretaryTreasurer ∧ 7 ≤ clearDays

/-- I-14, s. 446. Dual notice by registered mail to every member board and newspaper publication. -/
def regionalPublicNotice (registeredMailToEachMember publishedOnceInRegionalNewspaper : Prop) : Prop :=
  registeredMailToEachMember ∧ publishedOnceInRegionalNewspaper

/-- I-14, s. 447. Government may fill an overdue appointment on ministerial recommendation. -/
def governmentDefaultAppointment (divisionAppointment notMadeInDueTime ministerRecommends : Prop) : Prop :=
  divisionAppointment ∧ notMadeInDueTime ∧ ministerRecommends

/-- I-14, s. 448. Three formal acts required for delegation or changes to conditions. -/
def regionalDelegation (schoolBoardResolution regionalBoardAcceptsByResolution ministerApproves : Prop) : Prop :=
  schoolBoardResolution ∧ regionalBoardAcceptsByResolution ∧ ministerApproves

/-- I-14, s. 449. Alternative triggers of discretionary government cessation order. -/
def regionalBoardCessationOrder (allSeekMunicipalUnion allThenRequestCessation soleMember soleMemberResolution : Prop) : Prop :=
  (allSeekMunicipalUnion ∧ allThenRequestCessation) ∨ (soleMember ∧ soleMemberResolution)

/-- I-14, s. 450. Fixed-term, board-funded agreement for qualifying attendance elsewhere. -/
def otherSchoolAttendanceAgreement (fixedTerm childrenUnderBoardJurisdiction outsideBoardSchoolOrPrivateInstitution compliesWithMinisterRules boardPays : Prop) : Prop :=
  fixedTerm ∧ childrenUnderBoardJurisdiction ∧ outsideBoardSchoolOrPrivateInstitution ∧ compliesWithMinisterRules ∧ boardPays

/-- I-14, s. 451. Board power to sue for assessments, fees or arrears. -/
def schoolDebtRecovery (sumDueForAssessmentOrMonthlyFeesOrArrears : Prop) : Prop :=
  sumDueForAssessmentOrMonthlyFeesOrArrears

/-- I-14, s. 452. Claim must exceed $500 for statutory appeal. -/
def schoolRecoveryAppealThreshold (amountClaimedCents : Nat) : Prop :=
  50000 < amountClaimedCents

/-- I-14, s. 453. Action in board's name under a resolution. -/
def schoolBoardActionAuthorization (inBoardName resolutionForAction : Prop) : Prop :=
  inBoardName ∧ resolutionForAction

/-- I-14, s. 454. Per-offence fine range. -/
def generalOffenceFineRange (dollars : Nat) : Prop :=
  5 ≤ dollars ∧ dollars ≤ 10

/-- I-14, s. 455. Fine range for fraudulent education funding certificate or return. -/
def falseReturnFineRange (dollars : Nat) : Prop :=
  10 ≤ dollars ∧ dollars ≤ 40

/-- I-14, s. 456. Daily fine range starts after notice service. -/
def retainedPropertyDailyFineRange (daysSinceNoticeService dollars : Nat) : Prop :=
  0 < daysSinceNoticeService ∧ 5 ≤ dollars ∧ dollars ≤ 20

/-- I-14, s. 457. Maximum fine for voluntary school disruption. -/
def schoolDisruptionFineCap (dollars : Nat) : Prop :=
  dollars ≤ 20

/-- I-14, s. 460. Local school fund receives fines unless proceedings were instituted by the Attorney General or DCPP. -/
def fineToSchoolFund (offenceInSchoolMunicipality institutedByAGOrDCPP : Prop) : Prop :=
  offenceInSchoolMunicipality ∧ ¬ institutedByAGOrDCPP

/-- I-14, s. 461. Three groups of grounds to contest in Court of Québec. -/
def contestationGround (schoolSiteOrConstructionDecision neglectedSection213Or235 authorizedAdministratorBoundaryDecision : Prop) : Prop :=
  schoolSiteOrConstructionDecision ∨ neglectedSection213Or235 ∨ authorizedAdministratorBoundaryDecision

/-- I-14, s. 462. Ratepayer's 15-day window where §293 notice required. -/
def noticeBasedContestationTiming (municipalRatepayer section293NoticeRequired : Prop) (daysAfterNotice : Nat) : Prop :=
  municipalRatepayer ∧ section293NoticeRequired ∧ 0 < daysAfterNotice ∧ daysAfterNotice ≤ 15

/-- I-14, s. 463. Written grounds and bailiff service for ordinary contestation. -/
def ordinaryContestationService (writtenNoticeStatesGrounds servedByBailiff servedOnSecretaryTreasurerInPermittedManner : Prop) : Prop :=
  writtenNoticeStatesGrounds ∧ servedByBailiff ∧ servedOnSecretaryTreasurerInPermittedManner

/-- I-14, s. 464. Five days after service to file duplicate and service certificate. -/
def returnOfContestationNotice (duplicateAndServiceCertificateFiled : Prop) (daysAfterService : Nat) : Prop :=
  duplicateAndServiceCertificateFiled ∧ daysAfterService ≤ 5

/-- I-14, s. 465. Secretary-treasurer files matter documents within ten days after service at 10 a.m. -/
def filingMatterDocuments (allDocumentsFiledBySecretaryTreasurer atTenAM : Prop) (daysAfterService : Nat) : Prop :=
  allDocumentsFiledBySecretaryTreasurer ∧ atTenAM ∧ daysAfterService ≤ 10

/-- I-14, s. 466. Hearing on fifth working day after enrolment or another day fixed by judge. -/
def contestationHearingTiming (judgeFixedOtherDay : Prop) (workingDaysAfterEnrolment : Nat) : Prop :=
  judgeFixedOtherDay ∨ workingDaysAfterEnrolment = 5

/-- I-14, s. 467. Statutory contestation or recourse takes priority. -/
def contestationHasPriority (isStatutoryContestationOrRecourse : Prop) : Prop :=
  isStatutoryContestationOrRecourse

/-- I-14, s. 468. Kinds of relief available by judgment. -/
def contestationOrders (order : String) : Prop :=
  order ∈ ["confirm", "annul", "rectify procedure", "substitute decision", "order exercise of powers"]

/-- I-14, s. 469. Up to $20 per day of delay implementing order to act. -/
def delayPenaltyCap (daysOfDelay penaltyDollars : Nat) : Prop :=
  penaltyDollars ≤ 20 * daysOfDelay

/-- I-14, s. 470. Execution suspended pending judgment for qualifying contestation. -/
def executionSuspended (qualifyingContestedDecision judgmentRendered : Prop) : Prop :=
  qualifyingContestedDecision ∧ ¬ judgmentRendered

/-- I-14, s. 472. Agricultural instruction requirement for schools in specified municipalities. -/
def agricultureTeachingRequired (schoolInLocalMunicipalityGovernedByMunicipalCode : Prop) : Prop :=
  schoolInLocalMunicipalityGovernedByMunicipalCode

/-- I-14, s. 473. Minister may form one or two committees. -/
def agriculturalTeachingCommitteeCount (count : Nat) : Prop :=
  1 ≤ count ∧ count ≤ 2

/-- I-14, s. 474. Five-to-nine-member requirement for each committee. -/
def agriculturalTeachingCommitteeSize (members : Nat) : Prop :=
  5 ≤ members ∧ members ≤ 9

/-- I-14, s. 475. School board may assume establishment, maintenance or development costs of school libraries. -/
def schoolLibrarySpending (establishing maintaining developing : Prop) : Prop :=
  establishing ∨ maintaining ∨ developing

end QuebecLaw.CreeInuitNaskapiEducation.Provisions501To550
