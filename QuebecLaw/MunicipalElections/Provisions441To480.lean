namespace QuebecLaw.MunicipalElections.Provisions441To480

/-- E-2.2, s. 362. -/
def conflictRuleExceptionApplies
    (dutyCompensationOrTerms tooMinorToInfluenceReasonably : Prop) : Prop :=
  dutyCompensationOrTerms ∨ tooMinorToInfluenceReasonably

/-- E-2.2, s. 363. -/
def municipalBodyForConflictDivision (municipalBodyUnderSection307 : Prop) : Prop :=
  municipalBodyUnderSection307

/-- E-2.2, s. 364. -/
def duringElectionPeriod (dayRelativeToPoll : Int) (beforeStationsCloseOnPollingDay : Prop) : Prop :=
  -44 ≤ dayRelativeToPoll ∧
    (dayRelativeToPoll < 0 ∨ (dayRelativeToPoll = 0 ∧ beforeStationsCloseOnPollingDay))

/-- E-2.2, s. 365. -/
def financingDivisionsPopulationApplies
    (population : Nat) (previouslyApplied ministerialExceptionApplies : Prop) : Prop :=
  5000 ≤ population ∨ (previouslyApplied ∧ ¬ ministerialExceptionApplies)

/-- E-2.2, s. 366. -/
def financingCessationOrderAvailable (population : Nat) (requestMade : Prop) : Prop :=
  population < 5000 ∧ requestMade

/-- E-2.2, s. 367. -/
def financingStudyAuthorized (concernsMunicipalPoliticalFinancingAndExpenses : Prop) : Prop :=
  concernsMunicipalPoliticalFinancingAndExpenses

/-- E-2.2, s. 368. -/
def financingInformationResponseSatisfied
    (validChiefElectoralOfficerRequest requiredInformationFurnished : Prop) (days : Nat) : Prop :=
  validChiefElectoralOfficerRequest → requiredInformationFurnished ∧ days ≤ 30

/-- E-2.2, s. 375. -/
def delegatedCandidateAuthorizationAllowed
    (ceoAuthority compliantIndependentApplication returningOfficer designatedReceivingAssistant electionPeriod : Prop) : Prop :=
  ceoAuthority ∧
    compliantIndependentApplication ∧ (returningOfficer ∨ (designatedReceivingAssistant ∧ electionPeriod))

/-- E-2.2, s. 376. -/
def treasurerUnderChiefElectoralOfficer (actingToImplementChapter : Prop) : Prop :=
  actingToImplementChapter

/-- E-2.2, s. 376.1. -/
def treasurerRule88point1Applies (adaptedRule88point1Applies : Prop) : Prop :=
  adaptedRule88point1Applies

/-- E-2.2, s. 377. -/
def tariffMakingAuthoritySatisfied
    (councilSetsTariff delegatedExecutiveCommitteeSetsTariff : Prop) : Prop :=
  councilSetsTariff ∨ delegatedExecutiveCommitteeSetsTariff

/-- E-2.2, s. 378. -/
def partyLeaderRequirementSatisfied (hasLeader leaderElectorInActivityMunicipality : Prop) : Prop :=
  hasLeader ∧ leaderElectorInActivityMunicipality

/-- E-2.2, s. 379. -/
def interimLeaderResponseSatisfied
    (vacancy interimLeaderAppointed ceoNotified : Prop) (daysSinceVacancy : Nat) : Prop :=
  vacancy → interimLeaderAppointed ∧ ceoNotified ∧ daysSinceVacancy ≤ 30

/-- E-2.2, s. 380. -/
def officialRepresentativeRequired (partyOrIndependent seekingOrHoldingAuthorization : Prop) : Prop :=
  partyOrIndependent ∧ seekingOrHoldingAuthorization

/-- E-2.2, s. 381. -/
def officialAgentRequired (authorizedParty independentCandidate : Prop) : Prop :=
  authorizedParty ∨ independentCandidate

/-- E-2.2, s. 382. -/
def independentRepresentativeAgentIdentitySatisfied (authorizedIndependent samePerson : Prop) : Prop :=
  authorizedIndependent → samePerson

/-- E-2.2, s. 383. -/
def representativeCorruptPracticeDisqualification
    (qualifyingFinalConviction : Prop) (completedYearsSinceFinalJudgment : Nat) : Prop :=
  qualifyingFinalConviction ∧ completedYearsSinceFinalJudgment < 5

/-- E-2.2, s. 384. -/
def designationWritingSatisfied
    (authorizedDesignator designatedPersonConsents countersigned : Prop) : Prop :=
  authorizedDesignator ∧ designatedPersonConsents ∧ countersigned

/-- E-2.2, s. 385. -/
def deputyCapReductionAvailable
    (beforeExpenseReturn writtenByOfficialAgent : Prop) (newCap expensesAlreadyLawfullyIncurredOrAuthorized : Nat) : Prop :=
  beforeExpenseReturn ∧
    writtenByOfficialAgent ∧ expensesAlreadyLawfullyIncurredOrAuthorized ≤ newCap

/-- E-2.2, s. 386. -/
def financingOfficerResignationSatisfied
    (writingSigned givenToAppointingPerson copySentToCeo : Prop) : Prop :=
  writingSigned ∧ givenToAppointingPerson ∧ copySentToCeo

/-- E-2.2, s. 387. -/
def partyAgentVacancyExceptionApplies
    (officesPreviouslySeparate agentOfficeVacant leaderJoinsOffices : Prop) : Prop :=
  officesPreviouslySeparate ∧ agentOfficeVacant ∧ leaderJoinsOffices

/-- E-2.2, s. 387.1. -/
def partyRepresentativeInitialTrainingTimely (daysAfterRegisterEntry : Nat) : Prop :=
  daysAfterRegisterEntry ≤ 30

/-- E-2.2, s. 388. -/
def auditorAppointmentSatisfied
    (leaderAppointed entitledToPractisePublicAuditingInQuebec : Prop) (daysAfterAuthorization : Nat) : Prop :=
  leaderAppointed ∧ entitledToPractisePublicAuditingInQuebec ∧ daysAfterAuthorization ≤ 30

/-- E-2.2, s. 389. -/
def auditorAssociateOrEmployeeDisqualified
    (associateOrEmployeeOfPersonInItemsOneToEight : Prop) : Prop :=
  associateOrEmployeeOfPersonInItemsOneToEight

/-- E-2.2, s. 390. -/
def auditorResignationSatisfied (signedWriting sentToPartyLeader copySentToCeo : Prop) : Prop :=
  signedWriting ∧ sentToPartyLeader ∧ copySentToCeo

/-- E-2.2, s. 391. -/
def auditorVacancyFilledTimely (daysAfterVacancy : Nat) : Prop :=
  daysAfterVacancy ≤ 30

/-- E-2.2, s. 392. -/
def newPartyLeaderNoticeDocumentSatisfied
    (compliantResolution providedCopy : Prop) (certifyingOfficers : Nat) : Prop :=
  compliantResolution ∧ providedCopy ∧ 2 ≤ certifyingOfficers

/-- E-2.2, s. 393. -/
def independentCandidateNoticeSatisfied
    (appointmentOrVacancy writtenNoticeWithoutDelay initialAppointmentDeemedNotified : Prop) : Prop :=
  appointmentOrVacancy → writtenNoticeWithoutDelay ∨ initialAppointmentDeemedNotified

/-- E-2.2, s. 394. -/
def officialAgentListDutySatisfied
    (postedAtElectionPeriodStart atMunicipalOffice includesRequiredAgents keptCurrent : Prop) : Prop :=
  postedAtElectionPeriodStart ∧ atMunicipalOffice ∧ includesRequiredAgents ∧ keptCurrent

/-- E-2.2, s. 395. -/
def politicalFinancingAuthorizationRequired
    (partyOrIndependent solicitsOrCollectsContributions incursExpenses contractsLoans : Prop) : Prop :=
  partyOrIndependent ∧ (solicitsOrCollectsContributions ∨ incursExpenses ∨ contractsLoans)

/-- E-2.2, s. 397. -/
def partySupporterMinimum (population : Nat) : Option Nat :=
  if 100000 ≤ population then some 100 else if 50000 ≤ population then some 50 else if 5000 ≤ population then some 25 else none

/-- E-2.2, s. 398. -/
def partyAuthorizationGrantGate
    (compliantApplication nameIncludesIndependent nameLikelyMisleadsContributors : Prop) : Prop :=
  compliantApplication ∧ ¬ nameIncludesIndependent ∧ ¬ nameLikelyMisleadsContributors

/-- E-2.2, s. 399. -/
def partyNameChangeApprovalGate
    (leaderWrittenApplication nameIncludesIndependent nameLikelyMisleadsContributors electionPeriod : Prop) : Prop :=
  leaderWrittenApplication ∧
    ¬ nameIncludesIndependent ∧ ¬ nameLikelyMisleadsContributors ∧ ¬ electionPeriod

end QuebecLaw.MunicipalElections.Provisions441To480
