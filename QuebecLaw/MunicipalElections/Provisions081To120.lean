namespace QuebecLaw.MunicipalElections.Provisions081To120

/-- E-2.2, s. 63: Municipal employment ground and volunteer firefighter exception. -/
def MunicipalEmployeeElectionIneligibilityGroundApplies (municipalOfficerOrEmployee occasionalVolunteerFirefighter : Prop) : Prop :=
  municipalOfficerOrEmployee ∧ ¬ occasionalVolunteerFirefighter

/-- E-2.2, s. 64: Ineligibility pending transmission of a late required return or report. -/
def MunicipalPastElectionReportDefaultIneligibilityApplies (coveredLeaderOrPriorIndependentCandidate prescribedTimeExpired requiredReturnOrReportTransmitted : Prop) : Prop :=
  coveredLeaderOrPriorIndependentCandidate ∧ prescribedTimeExpired ∧ ¬ requiredReturnOrReportTransmitted

/-- E-2.2, s. 65: Four-year ineligibility from qualifying debt default. -/
def MunicipalPastIndependentDebtDefaultIneligibilityApplies (pastIndependentCandidate defaultOnCoveredDebts : Prop) (yearsSinceDefault : Nat) : Prop :=
  pastIndependentCandidate ∧ defaultOnCoveredDebts ∧ yearsSinceDefault < 4

/-- E-2.2, s. 66: Listed existing council disqualification entails ineligibility. -/
def MunicipalCouncilDisqualificationCausesIneligibility (disqualifiedUnderSections301Through307 : Prop) : Prop :=
  disqualifiedUnderSections301Through307

/-- E-2.2, s. 67: Other municipality holding, candidacy or recent election grounds. -/
def MunicipalOtherCouncilElectionIneligibilityGroundApplies (holdsOfficeElsewhere candidateElsewhere declaredElectedElsewhere : Prop) (daysSinceDeclaration : Nat) : Prop :=
  holdsOfficeElsewhere ∨ candidateElsewhere ∨ (declaredElectedElsewhere ∧ daysSinceDeclaration ≤ 30)

/-- E-2.2, s. 68: Two named officers are included among election officers. -/
def MunicipalReturningOfficerAndClerkAreElectionOfficers (returningOfficer electionClerk : Prop) : Prop :=
  returningOfficer ∨ electionClerk

/-- E-2.2, s. 69: Five-year corrupt-practice disqualification from final judgment. -/
def MunicipalElectionOfficerCorruptPracticeDisqualificationApplies (qualifyingCorruptPracticeConviction finalJudgment : Prop) (yearsSinceFinalJudgment : Nat) : Prop :=
  qualifyingCorruptPracticeConviction ∧ finalJudgment ∧ yearsSinceFinalJudgment < 5

/-- E-2.2, s. 70: Commission authorization for ex officio returning officer to refuse. -/
def MunicipalExOfficioReturningOfficerRefusalAuthorized (officerIsMunicipalClerkOrClerkTreasurer commissionAuthorizedRefusal : Prop) : Prop :=
  officerIsMunicipalClerkOrClerkTreasurer ∧ commissionAuthorizedRefusal

/-- E-2.2, s. 70.0.1: Alternate returning officer appointment authority and four-year cap. -/
def MunicipalAlternateReturningOfficerTermAndAuthorizationSatisfied (clerkOrClerkTreasurerAlsoDirectorGeneral commissionAuthorized : Prop) (termYears : Nat) : Prop :=
  clerkOrClerkTreasurerAlsoDirectorGeneral ∧ commissionAuthorized ∧ termYears ≤ 4

/-- E-2.2, s. 70.0.2: Commission may dismiss appointed returning officer for cause after opportunity to be heard. -/
def MunicipalCommissionDismissalOfAppointedReturningOfficerAvailable (appointedUnder70Point0Point1 cause opportunityToBeHeard : Prop) : Prop :=
  appointedUnder70Point0Point1 ∧ cause ∧ opportunityToBeHeard

/-- E-2.2, s. 70.1: Written invitations to at least two enterprises for election-period contracts of at least $25,000. -/
def MunicipalElectionContractInvitationalTenderRouteAvailable (withinStatutoryElectionPeriod writtenTenderInvitations : Prop) (expenditure enterprisesInvited : Nat) : Prop :=
  withinStatutoryElectionPeriod ∧ writtenTenderInvitations ∧ 25000 ≤ expenditure ∧ 2 ≤ enterprisesInvited

/-- E-2.2, s. 71: Election operation includes training and direction of other officers. -/
def MunicipalReturningOfficerTrainingAndDirectionDutySatisfied (trainedOtherOfficers directedTheirWork : Prop) : Prop :=
  trainedOtherOfficers ∧ directedTheirWork

/-- E-2.2, s. 72: Ordinary appointment before notice of election. -/
def MunicipalElectionClerkOrdinaryAppointmentTimingSatisfied (appointedByReturningOfficer appointmentBeforeElectionNotice : Prop) : Prop :=
  appointedByReturningOfficer ∧ appointmentBeforeElectionNotice

/-- E-2.2, s. 73: Clerk assists through delegated duties. -/
def MunicipalElectionClerkExercisesDelegatedDuty (returningOfficerDelegatedDuty : Prop) : Prop :=
  returningOfficerDelegatedDuty

/-- E-2.2, s. 74: Returning officer may appoint necessary assistants. -/
def MunicipalElectionAssistantAppointmentAvailable (returningOfficerConsidersAssistantNecessary : Prop) : Prop :=
  returningOfficerConsidersAssistantNecessary

/-- E-2.2, s. 75: Subdelegation requires returning officer's authorization. -/
def MunicipalElectionAssistantSubdelegationAuthorized (dutyDelegatedToAssistant returningOfficerAuthorizedSubdelegation : Prop) : Prop :=
  dutyDelegatedToAssistant ∧ returningOfficerAuthorizedSubdelegation

/-- E-2.2, s. 76: Single-station exception to separate role appointments. -/
def MunicipalSinglePollingStationOfficerSubstitutionAvailable (pollingStations : Nat) : Prop :=
  pollingStations = 1

/-- E-2.2, s. 77: Large-municipality recommended appointments and office-station exclusion. -/
def MunicipalPartyRecommendationAppointmentRuleApplies (multipleAuthorizedPartiesElectedAtLastGeneralElection stationAtReturningOfficerOffice : Prop) (population : Nat) : Prop :=
  multipleAuthorizedPartiesElectedAtLastGeneralElection ∧ 100000 ≤ population ∧ ¬ stationAtReturningOfficerOffice

/-- E-2.2, s. 78: Signed recommendation and ordinary deadline of 4:30 p.m. on 16th day before poll. -/
def MunicipalPartyRecommendationOrdinaryDeadlineSatisfied (signedByLeaderOrDesignee : Prop) (daysBeforePolling minutesAfterMidnight : Nat) : Prop :=
  signedByLeaderOrDesignee ∧ (16 < daysBeforePolling ∨ (daysBeforePolling = 16 ∧ minutesAfterMidnight ≤ 990))

/-- E-2.2, s. 79: Returning officer selects appointee when listed defect occurs. -/
def MunicipalReturningOfficerMustSelectReplacement (lateRecommendation unqualifiedRecommended unableOrRefuses partyNoLongerAuthorized : Prop) : Prop :=
  lateRecommendation ∨ unqualifiedRecommended ∨ unableOrRefuses ∨ partyNoLongerAuthorized

/-- E-2.2, s. 80: Core polling conduct, order, franchise and secrecy responsibilities. -/
def MunicipalDeputyReturningOfficerPollingConductDutySatisfied (properPollingConduct maintainedStationOrder facilitatedVoting ensuredBallotSecrecy : Prop) : Prop :=
  properPollingConduct ∧ maintainedStationOrder ∧ facilitatedVoting ∧ ensuredBallotSecrecy

/-- E-2.2, s. 81: Records matters in poll book and assists deputy returning officer. -/
def MunicipalPollClerkPollingDutiesSatisfied (recordedPollingParticulars assistedDeputyReturningOfficer : Prop) : Prop :=
  recordedPollingParticulars ∧ assistedDeputyReturningOfficer

/-- E-2.2, s. 81.1: Identity panel required at place containing a station. -/
def MunicipalPollingPlaceIdentityPanelRequired (placeContainsPollingStation : Prop) : Prop :=
  placeContainsPollingStation

/-- E-2.2, s. 81.2: Special station panel chaired by deputy and includes poll clerk. -/
def MunicipalSpecialStationPanelCompositionSatisfied (isMobileOrReturningOfficerOfficeStation deputyReturningOfficerChairs pollClerkMember : Prop) : Prop :=
  isMobileOrReturningOfficerOfficeStation ∧ deputyReturningOfficerChairs ∧ pollClerkMember

/-- E-2.2, s. 82: Mandatory appointment for five or more grouped stations except municipal concentration exception. -/
def MunicipalInformationAndOrderOfficerRequired (allMunicipalStationsGroupedInSamePlace : Prop) (stationsGroupedAtPlace : Nat) : Prop :=
  5 ≤ stationsGroupedAtPlace ∧ ¬ allMunicipalStationsGroupedInSamePlace

/-- E-2.2, s. 83: Elector direction and orderly access to polling stations. -/
def MunicipalInformationAndOrderOfficerAccessDutiesSatisfied (receivedAndDirectedElectors ensuredStationAccess maintainedOrderlyAccess : Prop) : Prop :=
  receivedAndDirectedElectors ∧ ensuredStationAccess ∧ maintainedOrderlyAccess

/-- E-2.2, s. 84: Retention of necessary temporary services. -/
def MunicipalTemporaryElectionSupportAvailable (returningOfficerConsidersServicesNecessaryForElection : Prop) : Prop :=
  returningOfficerConsidersServicesNecessaryForElection

/-- E-2.2, s. 85: Oath before assumption of office unless exception applies. -/
def MunicipalElectionOfficerOathRequired (electionOfficer statutoryReturningOfficerException : Prop) : Prop :=
  electionOfficer ∧ ¬ statutoryReturningOfficerException

/-- E-2.2, s. 86: Partisan activity barred during scheduled duty days. -/
def MunicipalElectionOfficerPartisanActivityProhibited (electionOfficer scheduledDutyDay partisanActivity : Prop) : Prop :=
  electionOfficer ∧ scheduledDutyDay ∧ partisanActivity

/-- E-2.2, s. 87: Prompt posting of election officer on list after oath. -/
def MunicipalElectionOfficerPostingDutyTriggered (oathMade : Prop) : Prop :=
  oathMade

/-- E-2.2, s. 88: Remuneration or allowance for performed duties. -/
def MunicipalElectionOfficerCompensationEntitlement (electionOfficer dutiesPerformed : Prop) : Prop :=
  electionOfficer ∧ dutiesPerformed

/-- E-2.2, s. 88.1: Good-faith protection against municipal penalty regardless of election period. -/
def MunicipalElectionOfficerProtectedFromPenalty (electionOfficerAlsoMunicipalOfficerOrEmployee actedInGoodFaith inPerformanceOfDuties : Prop) : Prop :=
  electionOfficerAlsoMunicipalOfficerOrEmployee ∧ actedInGoodFaith ∧ inPerformanceOfDuties

/-- E-2.2, s. 88.2: Statutory exclusion from N-1.1. -/
def MunicipalElectionOfficerLabourStandardsActExcluded (electionOfficer : Prop) : Prop :=
  electionOfficer

/-- E-2.2, s. 89: Recommendations and directives about returning officer duties. -/
def MunicipalChiefElectoralOfficerDirectionAvailable (recommendationOrDirectiveConcernsReturningOfficerDuties : Prop) : Prop :=
  recommendationOrDirectiveConcernsReturningOfficerDuties

/-- E-2.2, s. 90: Discretionary assistance on request. -/
def MunicipalChiefElectoralOfficerAssistanceAvailable (returningOfficerRequested assistanceNeededForDuties : Prop) : Prop :=
  returningOfficerRequested ∧ assistanceNeededForDuties

/-- E-2.2, s. 90.1: Inquiry into listed provisions on initiative or by request. -/
def MunicipalChiefElectoralOfficerInquiryAvailable (concernsListedProvisions ownInitiative requestedByPerson : Prop) : Prop :=
  concernsListedProvisions ∧ (ownInitiative ∨ requestedByPerson)

/-- E-2.2, s. 90.2: Discretion to decline or stop inquiry on listed grounds. -/
def MunicipalChiefElectoralOfficerMayRefuseInquiry (considersFrivolousVexatiousOrBadFaith considersUnnecessary : Prop) : Prop :=
  considersFrivolousVexatiousOrBadFaith ∨ considersUnnecessary

/-- E-2.2, s. 90.3: Written reasons required upon rejecting requested inquiry. -/
def MunicipalChiefElectoralOfficerInquiryRefusalReasonsRequired (inquiryRequestedByPerson refusedToBeginOrContinue : Prop) : Prop :=
  inquiryRequestedByPerson ∧ refusedToBeginOrContinue

/-- E-2.2, s. 90.4: Commissioner powers during inquiry except imprisonment. -/
def MunicipalChiefElectoralOfficerInquiryPowerGate (chiefOrDesignee actingOnInquiry powerWithinCommissionersAuthority seeksImprisonment : Prop) : Prop :=
  chiefOrDesignee ∧ actingOnInquiry ∧ powerWithinCommissionersAuthority ∧ ¬ seeksImprisonment

/-- E-2.2, s. 90.5: Conditional power to adapt a covered provision to achieve its object. -/
def MunicipalChiefElectoralOfficerAdaptationConditions (withinElectionPeriod errorEmergencyOrExceptionalCircumstance coveredRuleFailsToMeetDemands ministerInformedBeforeDecision : Prop) : Prop :=
  withinElectionPeriod ∧ errorEmergencyOrExceptionalCircumstance ∧ coveredRuleFailsToMeetDemands ∧ ministerInformedBeforeDecision

end QuebecLaw.MunicipalElections.Provisions081To120
