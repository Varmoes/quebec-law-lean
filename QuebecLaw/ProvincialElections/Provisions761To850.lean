namespace QuebecLaw.ProvincialElections.Provisions761To850

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- E-3.3, s. 476. Contentious procedure, priority and finality of election appeal. -/
def electionAppealProceduralRule (usesContentiousProcedure heardByPreference finalCourtOfAppealJudgment : Prop) : Prop :=
  usesContentiousProcedure ∧ heardByPreference ∧ finalCourtOfAppealJudgment

/-- E-3.3, s. 477. Chief Electoral Officer sends certified judgment after finality. -/
def judgmentTransmissionTrigger (judgmentHasResJudicataStatus : Prop) : Prop :=
  judgmentHasResJudicataStatus

/-- E-3.3, s. 478. Assembly appointment on Prime Minister's motion with two-thirds support for an elector. -/
def chiefAppointmentApproval (primeMinisterMotion chosenFromElectors : Prop) (votesFor members : Nat) : Prop :=
  primeMinisterMotion ∧ chosenFromElectors ∧ 0 < members ∧ votesFor ≤ members ∧ 2 * members ≤ 3 * votesFor

/-- E-3.3, s. 479. Chief stays in office after expiry until reappointed or replaced. -/
def chiefHoldover (termExpired reappointedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplaced

/-- E-3.3, s. 480. Assembly dismissal threshold. -/
def chiefDismissalThreshold (votesFor members : Nat) : Prop :=
  0 < members ∧ votesFor ≤ members ∧ 2 * members ≤ 3 * votesFor

/-- E-3.3, s. 481. Schedule II oath before Assembly President and entry to office. -/
def chiefOathBeforeOffice (scheduleIIOath beforeAssemblyPresident beforeTakingOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeAssemblyPresident ∧ beforeTakingOffice

/-- E-3.3, s. 482. Duty to devote time exclusively to office. -/
def chiefExclusiveOfficeDuty (devotesTimeExclusivelyToDuties : Prop) : Prop :=
  devotesTimeExclusivelyToDuties

/-- E-3.3, s. 483. Government interim designation and six-month ceiling after consultation. -/
def interimChiefDesignation (chiefUnavailableOrVacancy partyLeadersConsulted : Prop) (months : Nat) : Prop :=
  chiefUnavailableOrVacancy ∧ partyLeadersConsulted ∧ months ≤ 6

/-- E-3.3, s. 484. Pre-appointment retirement-plan agreement gate. -/
def chiefRetirementElection (agreementBeforeAppointment representativeAuthorized : Prop) : Prop :=
  agreementBeforeAppointment ∧ representativeAuthorized

/-- E-3.3, s. 485. Chief executes Assembly mandates. -/
def chiefCarriesAssemblyMandates (mandateEntrustedByNationalAssembly : Prop) : Prop :=
  mandateEntrustedByNationalAssembly

/-- E-3.3, s. 486. Chief must ensure election officer training. -/
def chiefElectionOfficerTrainingDuty (inScopeElectionOfficer : Prop) : Prop :=
  inScopeElectionOfficer

/-- E-3.3, s. 487. Chief administers listed authorization functions. -/
def partyAndCandidateAuthorizationFunction (isPartyPartyAuthorityIndependentMemberOrCandidate : Prop) : Prop :=
  isPartyPartyAuthorityIndependentMemberOrCandidate

/-- E-3.3, s. 487.1. Chief reviews and may audit leadership campaign returns. -/
def leadershipCampaignReportOversight (isPrescribedLeadershipCampaignReportOrReturn : Prop) : Prop :=
  isPrescribedLeadershipCampaignReportOrReturn

/-- E-3.3, s. 488. Advice and information on Act administration on request. -/
def chiefPublicInformationAdvice (personAppliedForAdviceOnAdministration : Prop) : Prop :=
  personAppliedForAdviceOnAdministration

/-- E-3.3, s. 488.1. Contract regulation commences on Assembly Office approval. -/
def chiefContractRegulationCommences (officeApproved : Prop) : Prop :=
  officeApproved

/-- E-3.3, s. 488.2. Application to Chief subject to statutory exclusions. -/
def publicAdministrationActApplication (excludedProvision : Prop) : Prop :=
  ¬ excludedProvision

/-- E-3.3, s. 488.3. Financial Administration Act application except §§30–31. -/
def budgetBodyFinancialRuleApplies (isBudgetBodyProvision : Prop) (sectionNumber : String) : Prop :=
  isBudgetBodyProvision ∧ sectionNumber ≠ "30" ∧ sectionNumber ≠ "31"

/-- E-3.3, s. 489. Accepted and signed election-specific agreement has force of law. -/
def alternativeElectionAgreementBinding (leadersAccept leadersAndChiefSigned forElectionConcerned : Prop) : Prop :=
  leadersAccept ∧ leadersAndChiefSigned ∧ forElectionConcerned

/-- E-3.3, s. 489.1. Adaptation authority subject to conditions and represented-party consent. -/
def consensualElectionAdaptation (circumstancesRequire representedAuthorizedPartiesConsent isEnumeratedSubject : Prop) : Prop :=
  circumstancesRequire ∧ representedAuthorizedPartiesConsent ∧ isEnumeratedSubject

/-- E-3.3, s. 490. Exception gate for purposive adaptation during statutory period. -/
def emergencyElectionAdaptation (duringElectionEnumerationOrRevision errorEmergencyOrExceptionalCircumstances ruleDoesNotFit adaptationServesObject : Prop) : Prop :=
  duringElectionEnumerationOrRevision ∧ errorEmergencyOrExceptionalCircumstances ∧ ruleDoesNotFit ∧ adaptationServesObject

/-- E-3.3, s. 490.1. Compliance inspections by Chief. -/
def electionComplianceInspection (inspectionChecksActOrRegulations : Prop) : Prop :=
  inspectionChecksActOrRegulations

/-- E-3.3, s. 490.2. Threshold for statutory entry to inspect. -/
def inspectionEntryGate (authorizedInspector reasonableHour qualifyingPremises : Prop) : Prop :=
  authorizedInspector ∧ reasonableHour ∧ qualifyingPremises

/-- E-3.3, s. 490.3. Verified formal demand and reasonable deadline. -/
def formalInspectionDemand (formalDemand servedByPermittedMethod reasonableSpecifiedTime infoUsefulToVerifyCompliance : Prop) : Prop :=
  formalDemand ∧ servedByPermittedMethod ∧ reasonableSpecifiedTime ∧ infoUsefulToVerifyCompliance

/-- E-3.3, s. 490.4. Enforcement order prerequisites for failed disclosure or access. -/
def judicialInspectionComplianceOrder (courtOfQuebecJudgeInChambers provenStatutoryFailure professionalSecrecyUnavailable : Prop) (daysOfPriorNotice : Nat) : Prop :=
  courtOfQuebecJudgeInChambers ∧ provenStatutoryFailure ∧ professionalSecrecyUnavailable ∧ 5 ≤ daysOfPriorNotice

/-- E-3.3, s. 491. Inquiry authority on own initiative or request. -/
def chiefMayInquire (aboutAdministrationOfActOrRegulations : Prop) : Prop :=
  aboutAdministrationOfActOrRegulations

/-- E-3.3, s. 492. Grounds to decline or stop inquiry. -/
def inquiryRefusalGround (frivolous vexatious badFaith unnecessary : Prop) : Prop :=
  frivolous ∨ vexatious ∨ badFaith ∨ unnecessary

/-- E-3.3, s. 493. Duty to inform requester and give written reasons. -/
def refusalReasonsInWriting (personRequestedInquiry chiefRefusedToMakeOrPursue : Prop) : Prop :=
  personRequestedInquiry ∧ chiefRefusedToMakeOrPursue

/-- E-3.3, s. 493.1. Sworn information and grounds for third-party judicial production. -/
def thirdPartyProductionOrderGrounds (swornWrittenInformationByAuthorizedActor targetIsNotInvestigationSubject reasonableGroundsOffence reasonableGroundsRelevance reasonableGroundsPossessionOrControl : Prop) : Prop :=
  swornWrittenInformationByAuthorizedActor ∧ targetIsNotInvestigationSubject ∧ reasonableGroundsOffence ∧ reasonableGroundsRelevance ∧ reasonableGroundsPossessionOrControl

/-- E-3.3, s. 494. Incorporated inquiry powers except authority to imprison. -/
def inquiryCommissionerPower (chiefOrDesignate isInquiryCommissionerPower isImprisonmentPower : Prop) : Prop :=
  chiefOrDesignate ∧ isInquiryCommissionerPower ∧ ¬ isImprisonmentPower

/-- E-3.3, s. 495. Public Service Act governs appointments. -/
def chiefStaffAppointmentRule (appointmentCompliesWithPublicServiceAct : Prop) : Prop :=
  appointmentCompliesWithPublicServiceAct

/-- E-3.3, s. 495.1. Chief may delegate covered powers to staff subject to exceptions. -/
def staffDelegationGate (staffMember powerConferredByActOrRegulation fallsWithinReservedProvisions : Prop) : Prop :=
  staffMember ∧ powerConferredByActOrRegulation ∧ ¬ fallsWithinReservedProvisions

/-- E-3.3, s. 496. Authority to appoint up to two assistants. -/
def chiefAssistantCount (assistants : Nat) : Prop :=
  assistants ≤ 2

/-- E-3.3, s. 497. Chief may retain temporary necessary services. -/
def temporaryServices (temporary chiefConsidersNecessary : Prop) : Prop :=
  temporary ∧ chiefConsidersNecessary

/-- E-3.3, s. 498. Mail voting exception to bar on staff acting as election officers. -/
def staffElectionOfficerException (serviceConnectedToMailVoting : Prop) : Prop :=
  serviceConnectedToMailVoting

/-- E-3.3, s. 499. Staff oath before entry. -/
def staffOath (scheduleIIOath beforeChiefOrDesignate beforeTakingOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeChiefOrDesignate ∧ beforeTakingOffice

/-- E-3.3, s. 500. Signature gate for authenticity. -/
def authenticChiefDocument (emanatesFromChiefOrStaff chiefSigns staffSigns withinRegulatoryAuthority : Prop) : Prop :=
  emanatesFromChiefOrStaff ∧ (chiefSigns ∨ (staffSigns ∧ withinRegulatoryAuthority))

/-- E-3.3, s. 501. Signature prerequisite for binding or attributing document. -/
def chiefDocumentSignatureGate (chiefSigns listedOtherSigns withinRegulatoryAuthority : Prop) : Prop :=
  chiefSigns ∨ (listedOtherSigns ∧ withinRegulatoryAuthority)

/-- E-3.3, s. 501.1. Authorized facsimile and countersignature. -/
def chiefFacsimileRequirements (chiefAllows selectedDocument engravedLithographedOrPrinted authorizedCountersignature : Prop) : Prop :=
  chiefAllows ∧ selectedDocument ∧ engravedLithographedOrPrinted ∧ authorizedCountersignature

/-- E-3.3, s. 502. Chief appoints returning officer for each division. -/
def returningOfficerForEachDivision (isElectoralDivision : Prop) : Prop :=
  isElectoralDivision

/-- E-3.3, s. 503. Public competition and residence or directive route. -/
def returningOfficerCompetitionEligibility (publicCompetition qualifiedElector localDomicile directiveDomicile dutiesCanBeDoneSatisfactorily : Prop) : Prop :=
  publicCompetition ∧ qualifiedElector ∧ (localDomicile ∨ (directiveDomicile ∧ dutiesCanBeDoneSatisfactorily))

/-- E-3.3, s. 503.1. Who may be listed and cutoff at next competition. -/
def reserveCandidateListValidity (passedCompetition noReturningOfficerPositionAwarded nextCompetitionOccurred : Prop) : Prop :=
  passedCompetition ∧ noReturningOfficerPositionAwarded ∧ ¬ nextCompetitionOccurred

/-- E-3.3, s. 504. Public competition notice gives reasonable chance to apply. -/
def competitionNoticeRequirements (madePublic reasonableOpportunityForQualifiedPersons : Prop) : Prop :=
  madePublic ∧ reasonableOpportunityForQualifiedPersons

/-- E-3.3, s. 505. Renewal ceiling and positive performance evaluation. -/
def returningOfficerRenewal (positivePerformanceEvaluation : Prop) (renewalsAlreadyGranted : Nat) : Prop :=
  positivePerformanceEvaluation ∧ renewalsAlreadyGranted < 2

/-- E-3.3, s. 506. Chief may appoint substitute in listed cases. -/
def substituteReturningOfficerTrigger (absent unableToAct vacant : Prop) : Prop :=
  absent ∨ unableToAct ∨ vacant

/-- E-3.3, s. 507. Regulation determines conditions of exercise. -/
def returningOfficerConditionsByRegulation (conditionsDeterminedByRegulation : Prop) : Prop :=
  conditionsDeterminedByRegulation

/-- E-3.3, s. 508. Chief must publish appointment notice in Gazette. -/
def returningOfficerGazetteNotice (appointmentMade : Prop) : Prop :=
  appointmentMade

/-- E-3.3, s. 509. Oath required before taking office. -/
def returningOfficerOath (scheduleIIOath beforeChiefOrDesignate beforeTakingOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeChiefOrDesignate ∧ beforeTakingOffice

/-- E-3.3, s. 510. Disqualifying kinship, affinity and spouse relations for assistant appointment. -/
def assistantReturningOfficerEligibility (spouse related allied : Prop) : Prop :=
  ¬ (spouse ∨ related ∨ allied)

/-- E-3.3, s. 511. Assistant replaces returning officer unless chief uses §506. -/
def assistantReplacesReturningOfficer (absentOrIncapacitated chiefUsesSection506 : Prop) : Prop :=
  absentOrIncapacitated ∧ ¬ chiefUsesSection506

/-- E-3.3, s. 512. Territorial responsibility under Chief's authority. -/
def returningOfficerTerritorialResponsibility (inAssignedDivision underChiefAuthority : Prop) : Prop :=
  inAssignedDivision ∧ underChiefAuthority

/-- E-3.3, s. 513. Enumerated discretionary dismissal grounds. -/
def returningOfficerDismissalGround (failsDuties partisanWork notQualified noncompliantWithOfficeRequirement : Prop) : Prop :=
  failsDuties ∨ partisanWork ∨ notQualified ∨ noncompliantWithOfficeRequirement

/-- E-3.3, s. 514. Statutory creation of advisory committee. -/
def advisoryCommitteeEstablished (establishedUnderElectionAct : Prop) : Prop :=
  establishedUnderElectionAct

/-- E-3.3, s. 515. Representation count per authorized represented party. -/
def advisoryPartyRepresentatives (representatives memberOfAssemblyRepresentatives : Nat) : Prop :=
  representatives = 3 ∧ 1 ≤ memberOfAssemblyRepresentatives ∧ memberOfAssemblyRepresentatives ≤ representatives

/-- E-3.3, s. 516. Chief presides over committee. -/
def advisoryCommitteeChair (presidingOfficerIsChief : Prop) : Prop :=
  presidingOfficerIsChief

/-- E-3.3, s. 517. Majority quorum including chair. -/
def advisoryCommitteeQuorum (chairPresent : Prop) (present total : Nat) : Prop :=
  chairPresent ∧ present ≤ total ∧ total < 2 * present

/-- E-3.3, s. 518. Expense reimbursement for eligible non-MNA member. -/
def committeeExpenseReimbursement (memberNotAssemblyMember expensesInOfficialDuties reasonableOrJustifiable : Prop) : Prop :=
  memberNotAssemblyMember ∧ expensesInOfficialDuties ∧ reasonableOrJustifiable

/-- E-3.3, s. 519. Chair request or one-third membership threshold. -/
def advisoryMeetingCall (chairRequested : Prop) (requesters members : Nat) : Prop :=
  chairRequested ∨ (0 < members ∧ requesters ≤ members ∧ members ≤ 3 * requesters)

/-- E-3.3, s. 520. Election Act advice excludes representation matters. -/
def advisorySubjectMatter (questionRelatesToAct concernsElectoralRepresentation : Prop) : Prop :=
  questionRelatesToAct ∧ ¬ concernsElectoralRepresentation

/-- E-3.3, s. 521. Committee may make work results public. -/
def advisoryResultsDisclosure (resultsOfCommitteeWork : Prop) : Prop :=
  resultsOfCommitteeWork

/-- E-3.3, s. 522. Chief periodically consults committee. -/
def periodicCommitteeConsultation (consultationsPeriodic aboutAdministrationOfAct : Prop) : Prop :=
  consultationsPeriodic ∧ aboutAdministrationOfAct

/-- E-3.3, s. 523. Prior submission for core directives and covered other directives outside specified periods. -/
def directiveRequiresPriorSubmission (coveredAuthorizationFundingOrExpenseDirective otherAuthorizedDirective inElectionOrEnumerationPeriod : Prop) : Prop :=
  coveredAuthorizationFundingOrExpenseDirective ∨ (otherAuthorizedDirective ∧ ¬ inElectionOrEnumerationPeriod)

/-- E-3.3, s. 524. Statutory creation of representation commission. -/
def representationCommissionEstablished (establishedUnderElectionAct : Prop) : Prop :=
  establishedUnderElectionAct

/-- E-3.3, s. 525. Chief chairs with two qualified elector commissioners. -/
def representationComposition (chiefChairs allOtherCommissionersQualifiedElectors : Prop) (otherCommissioners : Nat) : Prop :=
  chiefChairs ∧ allOtherCommissionersQualifiedElectors ∧ otherCommissioners = 2

/-- E-3.3, s. 526. Motion and two-thirds-of-members appointment resolution. -/
def representationCommissionerAppointment (primeMinisterMotion : Prop) (votesFor members : Nat) : Prop :=
  primeMinisterMotion ∧ 0 < members ∧ votesFor ≤ members ∧ 2 * members ≤ 3 * votesFor

/-- E-3.3, s. 527. Daily sitting payment is 1 percent of relevant annual minimum. -/
def commissionerDailyCompensation (minimumAnnualSalary amount : Nat) : Prop :=
  100 * amount = minimumAnnualSalary

/-- E-3.3, s. 528. Five-year commissioner term followed by holdover. -/
def commissionerHoldover (termExpired reappointedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplaced

/-- E-3.3, s. 529. Other commissioners take prescribed oath before entry. -/
def representationCommissionerOath (scheduleIIOath beforeAssemblyPresident beforeTakingOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeAssemblyPresident ∧ beforeTakingOffice

/-- E-3.3, s. 530. Two-thirds Assembly resolution needed for commissioner dismissal. -/
def representationDismissalThreshold (votesFor members : Nat) : Prop :=
  0 < members ∧ votesFor ≤ members ∧ 2 * members ≤ 3 * votesFor

/-- E-3.3, s. 531. 60 days for replacement of commissioner unable to act or vacating office. -/
def representationReplacementWindow (unableToActOrVacant : Prop) (daysElapsed : Nat) : Prop :=
  unableToActOrVacant ∧ daysElapsed ≤ 60

/-- E-3.3, s. 532. Commission sets boundaries using statutory criteria. -/
def commissionBoundaryFunction (appliesTitle2Chapter1PrinciplesAndCriteria : Prop) : Prop :=
  appliesTitle2Chapter1PrinciplesAndCriteria

/-- E-3.3, s. 533. Commission may appoint secretary. -/
def commissionSecretaryAppointment (appointedByCommission : Prop) : Prop :=
  appointedByCommission

/-- E-3.3, s. 534. Secretary's oath before Commission chair and entry. -/
def commissionSecretaryOath (scheduleIIOath beforeCommissionChair beforeTakingOffice : Prop) : Prop :=
  scheduleIIOath ∧ beforeCommissionChair ∧ beforeTakingOffice

/-- E-3.3, s. 535. Chair directs and administers Commission. -/
def commissionChairAdministration (actorIsCommissionChair : Prop) : Prop :=
  actorIsCommissionChair

/-- E-3.3, s. 536. Chief must provide required assistance including personnel. -/
def chiefAssistsCommission (requiredCommissionAssistanceInDischargeOfDuties : Prop) : Prop :=
  requiredCommissionAssistanceInDischargeOfDuties

/-- E-3.3, s. 537. Chair may appoint assistant for statutory duties. -/
def commissionChairAssistant (appointedByChair toAssistChairDuties : Prop) : Prop :=
  appointedByChair ∧ toAssistChairDuties

/-- E-3.3, s. 538. Protection from prosecution for specified good-faith acts. -/
def commissionGoodFaithProtection (isListedActor officialAct inExerciseOfFunctions goodFaith : Prop) : Prop :=
  isListedActor ∧ officialAct ∧ inExerciseOfFunctions ∧ goodFaith

/-- E-3.3, s. 539. Signature rule for authentic Commission materials. -/
def commissionDocumentAuthenticity (qualifyingMinutesDocumentOrCopy signedByChairAssistantOrSecretary : Prop) : Prop :=
  qualifyingMinutesDocumentOrCopy ∧ signedByChairAssistantOrSecretary

/-- E-3.3, s. 540. Signature prerequisite for binding or attribution. -/
def commissionBindingSignature (chairSigns assistantOrSecretarySigns withinPublishedRegulation : Prop) : Prop :=
  chairSigns ∨ (assistantOrSecretarySigns ∧ withinPublishedRegulation)

/-- E-3.3, s. 540.1. Commission subject to A-6.01 to corresponding extent. -/
def commissionPublicAdministrationScope (appliesToChiefPursuantTo488_2 : Prop) : Prop :=
  appliesToChiefPursuantTo488_2

/-- E-3.3, s. 541. Consolidated Revenue Fund covers specified costs. -/
def requiredElectionFunds (requiredForActAdministration requiredForAssignedFunctionUnderListedAct : Prop) : Prop :=
  requiredForActAdministration ∨ requiredForAssignedFunctionUnderListedAct

/-- E-3.3, s. 542. Annual deadline no later than September 30. -/
def annualActivityReportDeadline (month day : Nat) : Prop :=
  0 < month ∧ 0 < day ∧ (month < 9 ∨ (month = 9 ∧ day ≤ 30))

/-- E-3.3, s. 542.1. Committee review when Chief recommends verification. -/
def listVerificationReportReferral (chiefRecommendsPermanentListVerification : Prop) : Prop :=
  chiefRecommendsPermanentListVerification

/-- E-3.3, s. 542.2. Financing report to President before April 1. -/
def financeReportTiming (beforeApril1 : Prop) : Prop :=
  beforeApril1

/-- E-3.3, s. 543. Annual budget estimates due before April 1. -/
def budgetEstimateSubmissionTiming (beforeApril1 : Prop) : Prop :=
  beforeApril1

/-- E-3.3, s. 544. Assembly refers both estimates to parliamentary committee. -/
def budgetEstimateReference (chiefAndCommissionBudgetEstimates : Prop) : Prop :=
  chiefAndCommissionBudgetEstimates

/-- E-3.3, s. 545. Committee may study polling and qualifying unbudgetable mandate expenses. -/
def committeeExpenditureReview (pollRelated mandateExpenseNotForeseeableInPriorBudget : Prop) : Prop :=
  pollRelated ∨ mandateExpenseNotForeseeableInPriorBudget

/-- E-3.3, s. 546. Ordinary approval and tabling duty. -/
def budgetApprovalAndTabling (committeeApprovesBudget tablesReportInAssembly : Prop) : Prop :=
  committeeApprovesBudget ∧ tablesReportInAssembly

/-- E-3.3, s. 547. Tabling substitutes for approval during boundary work. -/
def representationBudgetDeemedApproval (boundariesBeingEstablished estimatesTabledInAssembly : Prop) : Prop :=
  boundariesBeingEstablished ∧ estimatesTabledInAssembly

/-- E-3.3, s. 548. Three months after Gazette publication for boundary expense report. -/
def boundaryExpenseReportTiming (monthsSinceGazettePublication : Nat) : Prop :=
  monthsSinceGazettePublication ≤ 3

/-- E-3.3, s. 549. Regulation-making authority for judicial recount tariff. -/
def recountTariffByRegulation (governmentRegulation setsJudicialRecountCostTariff : Prop) : Prop :=
  governmentRegulation ∧ setsJudicialRecountCostTariff

end QuebecLaw.ProvincialElections.Provisions761To850
