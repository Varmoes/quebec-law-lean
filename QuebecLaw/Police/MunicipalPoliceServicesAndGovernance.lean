namespace QuebecLaw.Police.MunicipalPoliceServicesAndGovernance

def section68PriorServiceMayCount
    (sureteMember entitledToCivilServicePensionServiceCredit participatesInSection65Plan
      contributionsRefunded : Bool) : Bool :=
  sureteMember && entitledToCivilServicePensionServiceCredit && participatesInSection65Plan &&
    !contributionsRefunded

inductive MunicipalOffenceJurisdiction where
  | statutoryOffence
  | municipalBylawOffence

def section69MunicipalForceHasJurisdiction (offence : MunicipalOffenceJurisdiction)
    (withinQuebec inMunicipalityOfAttachmentOrTerritoryServed : Bool) : Bool :=
  withinQuebec &&
    match offence with
    | .statutoryOffence => true
    | .municipalBylawOffence => inMunicipalityOfAttachmentOrTerritoryServed

def section70LocalTerritoryCoverageComplies (underJurisdictionOfPoliceForce : Bool) : Bool :=
  underJurisdictionOfPoliceForce

def section70MunicipalServiceLevel (populationServed : Nat) : Nat :=
  if populationServed < 100000 then 1
  else if populationServed < 250000 then 2
  else if populationServed < 500000 then 3
  else if populationServed < 1000000 then 4
  else 5

def section70SureteServiceLevel : Nat := 6

def section70SureteSuppliesHigherLevel
    (municipalRequiredLevel serviceLevel : Nat) (municipalForceAuthorizedForServiceLevel : Bool) :
    Bool :=
  decide (municipalRequiredLevel < serviceLevel ∧ serviceLevel ≤ section70SureteServiceLevel) &&
    !municipalForceAuthorizedForServiceLevel

def section70PoliceForcesMustCollaborate : Bool := true

def section70InvestigationTransferPermitted
    (policeOfficerSubjectToCriminalAllegation otherForceEmpoweredAtRequiredServiceLevel : Bool) :
    Bool :=
  policeOfficerSubjectToCriminalAllegation && otherForceEmpoweredAtRequiredServiceLevel

inductive MunicipalSharingPurpose where
  | jointEquipmentPremisesOrSpace
  | sharePolicingServicesDeterminedByMinister
  | shareInvestigationsEmergencyMeasuresOrSupport (ministerAuthorized : Bool)
  | other

def section70SharingAgreementPermitted (purpose : MunicipalSharingPurpose)
    (termYears : Nat) (preservesRequiredServiceObligations ministerApproved : Bool) : Bool :=
  decide (termYears ≤ 10) && preservesRequiredServiceObligations && ministerApproved &&
    match purpose with
    | .jointEquipmentPremisesOrSpace | .sharePolicingServicesDeterminedByMinister => true
    | .shareInvestigationsEmergencyMeasuresOrSupport authorized => authorized
    | .other => false

def section70EarlyTerminationPermitted (ministerApproved : Bool) : Bool :=
  ministerApproved

def section70SharingWithMinisterMayApplyToSurete (agreementConcludedWithPublicSecurityMinister :
    Bool) : Bool :=
  agreementConcludedWithPublicSecurityMinister

inductive MunicipalPoliceProvider where
  | municipalForce
  | sureteDuQuebec
  deriving DecidableEq

inductive MunicipalForceArrangement where
  | ownForce (ministerApprovedBylaw : Bool)
  | intermunicipalBoard
  | allServicesFromAnotherMunicipality

def section71MunicipalArrangementPermitted : MunicipalForceArrangement → Bool
  | .ownForce approved => approved
  | .intermunicipalBoard | .allServicesFromAnotherMunicipality => true

def section71MetropolitanProvider
    (inOneOfFourExceptedRegionalCountyMunicipalities ministerAuthorizedSurete : Bool) :
    MunicipalPoliceProvider :=
  if inOneOfFourExceptedRegionalCountyMunicipalities || ministerAuthorizedSurete then .sureteDuQuebec
  else .municipalForce

def section71MetropolitanMunicipalLevel (populationServed : Nat) : Nat :=
  max 2 (section70MunicipalServiceLevel populationServed)

def section71SureteAgreementComplies
    (termsUnderSection76 agreementWithRegionalCountyMunicipality
      directLocalAgreementWarrantedBySpecialCircumstances : Bool) : Bool :=
  termsUnderSection76 &&
    (agreementWithRegionalCountyMunicipality || directLocalAgreementWarrantedBySpecialCircumstances)

def section72NonMetropolitanProvider (population : Nat)
    (alreadyServedBySurete ministerAuthorizedTransferToMunicipalForce : Bool) :
    MunicipalPoliceProvider :=
  if population < 50000 || (alreadyServedBySurete && !ministerAuthorizedTransferToMunicipalForce) then
    .sureteDuQuebec
  else .municipalForce

def section72TransferRequestComplies (consultationHeldUnder73_1 reportSentToMinister : Bool) : Bool :=
  consultationHeldUnder73_1 && reportSentToMinister

inductive OwnPoliceForceTerritory where
  | section102_6Territory
  | kativikRegionalGovernment
  | indigenousCommunity
  | naskapiVillage
  | other
  deriving DecidableEq

def section72OwnForceAvailableRegardlessOfPopulation (territory : OwnPoliceForceTerritory) :
    Bool :=
  decide (territory ≠ .other)

def section72ServiceLevelExemptionApplies (territory : OwnPoliceForceTerritory)
    (otherForceNorthOf51stParallel suppliesServicesAgreedWithMinister : Bool) : Bool :=
  section72OwnForceAvailableRegardlessOfPopulation territory ||
    (otherForceNorthOf51stParallel && suppliesServicesAgreedWithMinister)

def section72_1MinisterMayDetermineProcedure
    (mustBeServedByMunicipalForce failedSection71Paragraph1 : Bool) : Bool :=
  mustBeServedByMunicipalForce && failedSection71Paragraph1

inductive PoliceForceChange where
  | abolition
  | reduction
  deriving DecidableEq

def section73ChangeAuthorized (change : PoliceForceChange)
    (ministerAuthorized consultationHeldAndReportSent consultedMunicipalAndPoliceOrganizations
      ministerSetOpinionDeadline : Bool) : Bool :=
  ministerAuthorized && (decide (change = .reduction) || consultationHeldAndReportSent) &&
    consultedMunicipalAndPoliceOrganizations && ministerSetOpinionDeadline

structure PoliceReplacementConsultation where
  heldByMayorOrDesignatedCouncilMember : Bool
  meetingCount : Nat
  noticeInNewspaperDistributedInMunicipality : Bool
  noticeDaysBeforeFirstMeeting : Nat
  noticeStatesDateTimeLocationAndPurposeOfEachMeeting : Bool
  noticeSummarizesServiceAndExpenseEffects : Bool
  noticeStatesCitizenParticipationAndWrittenCommentRights : Bool
  fostersCitizenParticipationAndOpenDiscussion : Bool

def section73_1ConsultationComplies (facts : PoliceReplacementConsultation) : Bool :=
  facts.heldByMayorOrDesignatedCouncilMember && decide (2 ≤ facts.meetingCount) &&
    facts.noticeInNewspaperDistributedInMunicipality && decide (30 ≤ facts.noticeDaysBeforeFirstMeeting) &&
    facts.noticeStatesDateTimeLocationAndPurposeOfEachMeeting &&
    facts.noticeSummarizesServiceAndExpenseEffects &&
    facts.noticeStatesCitizenParticipationAndWrittenCommentRights &&
    facts.fostersCitizenParticipationAndOpenDiscussion

def section73_1WrittenCommentTimely (daysAfterLastMeeting : Nat) : Bool :=
  decide (daysAfterLastMeeting ≤ 15)

def section73_2ReclassificationCommitteeRequired (changeAuthorized expedient : Bool) : Bool :=
  changeAuthorized && expedient

def section73_2CommitteeRemitComplies
    (examinesIntegrationInAnotherForceOrOtherMunicipalEmployment : Bool) : Bool :=
  examinesIntegrationInAnotherForceOrOtherMunicipalEmployment

def section73_2ChangeEffectiveDate (ministerDeterminedDate : Nat)
    (committeeRecommendationAndSixMonthDates : Option (Nat × Nat)) : Nat :=
  match committeeRecommendationAndSixMonthDates with
  | some (recommended, sixMonthsAfterEstablishment) => min recommended sixMonthsAfterEstablishment
  | none => ministerDeterminedDate

def section73_2CommitteeCompositionComplies
    (appointedByMinister onePublicSecurityAndOneMunicipalAffairsMember : Bool)
    (municipalOrganizationMembers policeAssociationMembers : Nat)
    (abolitionFollowedBySureteAgreement sureteAdministrationAndAssociationExtraMembersIncluded : Bool) :
    Bool :=
  appointedByMinister && onePublicSecurityAndOneMunicipalAffairsMember &&
    decide (municipalOrganizationMembers = 2 ∧ policeAssociationMembers = 2) &&
    (abolitionFollowedBySureteAgreement == sureteAdministrationAndAssociationExtraMembersIncluded)

def section74SharedServiceAgreementTermComplies (submittedForMinisterApproval : Bool)
    (termYears : Nat) : Bool :=
  submittedForMinisterApproval && decide (termYears ≤ 10)

def section74AgreementRenews (withdrawalNoticeMonthsBeforeExpiry : Option Nat) : Bool :=
  !decide (9 ≤ withdrawalNoticeMonthsBeforeExpiry.getD 0)

def section74RenewedTerm (initialTerm : Nat) (agreedReplacementTerm : Option Nat) : Nat :=
  agreedReplacementTerm.getD initialTerm

def section74WithdrawalConsultationComplies
    (gaveWithdrawalNotice heldSection73_1Consultation sentConsultationReportToMinister : Bool) :
    Bool :=
  !gaveWithdrawalNotice || (heldSection73_1Consultation && sentConsultationReportToMinister)

def section74OfficerIntegrationComplies
    (sureteWillProvideServices followedSection353_3 integratedAllAffectedOfficersBySeniority : Bool) :
    Bool :=
  if sureteWillProvideServices then followedSection353_3 else integratedAllAffectedOfficersBySeniority

def section75RelevantMunicipalPowersTransfer (intermunicipalBoardEstablishedForJointForce : Bool) :
    Bool :=
  intermunicipalBoardEstablishedForJointForce

inductive IntermunicipalPoliceBoardOffice where
  | directors
  | chair
  | secretary

inductive CorrespondingMunicipalOffice where
  | council
  | mayor
  | clerkOrClerkTreasurer
  deriving DecidableEq

def section75EquivalentPowers : IntermunicipalPoliceBoardOffice → CorrespondingMunicipalOffice
  | .directors => .council
  | .chair => .mayor
  | .secretary => .clerkOrClerkTreasurer

structure SureteMunicipalAgreementContents where
  numberOfOfficers : Bool
  serviceNatureScopeAndOtherConditions : Bool
  informationExchange : Bool
  agreementControlMeasures : Bool
  stationLocationIfAnyAndMunicipalPremisesCosts : Bool
  respectiveRolesAndResponsibilities : Bool
  disputeSettlementMechanism : Bool
  termYears : Nat
  territoryServed : Bool
  otherPublicSecurityCommitteeResponsibilities : Bool
  statementOfOffenceProcedure : Bool
  emergencyMeasures : Bool

def section76SureteAgreementComplies (contents : SureteMunicipalAgreementContents) : Bool :=
  contents.numberOfOfficers && contents.serviceNatureScopeAndOtherConditions &&
    contents.informationExchange && contents.agreementControlMeasures &&
    contents.stationLocationIfAnyAndMunicipalPremisesCosts && contents.respectiveRolesAndResponsibilities &&
    contents.disputeSettlementMechanism && decide (10 ≤ contents.termYears) &&
    contents.territoryServed && contents.otherPublicSecurityCommitteeResponsibilities &&
    contents.statementOfOffenceProcedure && contents.emergencyMeasures

def section77ServiceChargeComplies
    (calculatedUnderGovernmentRegulation borneByConcernedLocalMunicipalities : Bool) : Bool :=
  calculatedUnderGovernmentRegulation && borneByConcernedLocalMunicipalities

def section77RegulationMayVaryRate
    (byServiceNatureScopeOrMunicipalityCategory : Bool) : Bool :=
  byServiceNatureScopeOrMunicipalityCategory

def section77RegulationSetsTermsAndMayAuthorizeDefaultInterestOrOffset : Bool := true

def section78CommitteeCompositionComplies (municipalMembers sureteRepresentatives : Nat)
    (municipalMembersDulyDesignatedAndEligible sureteRepresentativesNonVoting includesStationDirector
      stationDirectorDesignatedAfterMunicipalMemberConsultation : Bool) : Bool :=
  decide (4 ≤ municipalMembers ∧ municipalMembers ≤ 7 ∧ sureteRepresentatives = 2) &&
    municipalMembersDulyDesignatedAndEligible && sureteRepresentativesNonVoting &&
    includesStationDirector && stationDirectorDesignatedAfterMunicipalMemberConsultation

def section78ChairComplies (chosenByCommitteeFromMunicipalMembers : Bool) (termYears : Nat) :
    Bool :=
  chosenByCommitteeFromMunicipalMembers && decide (termYears = 1)

def section78MeetingFrequencyComplies (calledByChair : Bool) (monthsBetweenMeetings : Nat) :
    Bool :=
  calledByChair && decide (monthsBetweenMeetings ≤ 2)

structure PublicSecurityCommitteeDuties where
  overseesAgreementAndAssessesServices : Bool
  setsAnnualPrioritiesAndReportsToPartiesAnnually : Bool
  participatesInAndAssessesSemiannualPlan : Bool
  approvesResourceOrganizationPlan : Bool
  participatesInStationSiteSelectionUsingRequiredFactors : Bool
  developsEvaluationCriteriaAndSharesCitizenViewsWhereAppropriate : Bool
  assessesStationChiefPerformance : Bool

def section78DutiesComply (duties : PublicSecurityCommitteeDuties) : Bool :=
  duties.overseesAgreementAndAssessesServices && duties.setsAnnualPrioritiesAndReportsToPartiesAnnually &&
    duties.participatesInAndAssessesSemiannualPlan && duties.approvesResourceOrganizationPlan &&
    duties.participatesInStationSiteSelectionUsingRequiredFactors &&
    duties.developsEvaluationCriteriaAndSharesCitizenViewsWhereAppropriate &&
    duties.assessesStationChiefPerformance

def section78AdvanceInformationRequired (sureteInterventionLikelyAffectsAssignedResources : Bool) :
    Bool :=
  sureteInterventionLikelyAffectsAssignedResources

def section78RecommendationsOrMinisterAdviceAvailable
    (relevantSureteRecommendationOrAdviceOnServicesUnderAgreement : Bool) : Bool :=
  relevantSureteRecommendationOrAdviceOnServicesUnderAgreement

def section79SureteMustProvideUnavailableRequiredService
    (municipalForceUnableToProvideServiceRequiredUnderSection70Or71 : Bool) : Bool :=
  municipalForceUnableToProvideServiceRequiredUnderSection70Or71

def section79MinisterMayDirectTemporarySureteSupport
    (forceCannotActEffectivelyBecauseResourceShortageOrOtherSeriousCause
      ministerInitiativeOrMunicipalityRequest : Bool) : Bool :=
  forceCannotActEffectivelyBecauseResourceShortageOrOtherSeriousCause &&
    ministerInitiativeOrMunicipalityRequest

def section80InterimScheduleCServicesRequired
    (municipalForceEstablished section74Or76AgreementEntered : Bool) : Bool :=
  !municipalForceEstablished && !section74Or76AgreementEntered

def section81MinisterMayOrderCorrections (investigationUnderActFoundInadequateServices : Bool) :
    Bool :=
  investigationUnderActFoundInadequateServices

def section81MinisterMayDirectSureteSubstitution
    (investigationFoundInadequacy orderedMeasuresStillUnimplemented : Bool) : Bool :=
  investigationFoundInadequacy && orderedMeasuresStillUnimplemented

def section81AdequacyAssessmentMayConsiderAvailableSureteServices : Bool := true

def section81_1OrganizationPlanUpdateRequired (necessary ministerRequested : Bool) : Bool :=
  necessary || ministerRequested

def section81_1PlanSubmittedForApprovalRequired (ministerRequestedSubmission : Bool) : Bool :=
  ministerRequestedSubmission

def section81_1PlanStatesRequiredServiceLevelMet (statesProvidingRequiredLevelServices : Bool) :
    Bool :=
  statesProvidingRequiredLevelServices

def section82MunicipalityPaysSection77Amount (sureteServicesProvidedUnderSubdivision : Bool) :
    Bool :=
  sureteServicesProvidedUnderSubdivision

def section83DirectorAppointmentComplies (termYears : Nat) (ministerAuthorizedShorterTerm : Bool) :
    Bool :=
  decide (5 ≤ termYears) || ministerAuthorizedShorterTerm

def section83NonrenewalNoticeComplies (notRenewing : Bool) (noticeMonthsBeforeEnd : Nat) : Bool :=
  !notRenewing || decide (6 ≤ noticeMonthsBeforeEnd)

def section83InterimDirectorMustBeAppointedWithoutDelay (positionVacant : Bool) : Bool :=
  positionVacant

def section83MunicipalDirectorGeneralHasAuthorityOverPoliceInvestigations : Bool := false

def section83MunicipalForceUnderPoliceDirectorCommand : Bool := true

def section84OathsComply (director schedulesAAndBOaths beforeMayor beforePoliceDirector : Bool) :
    Bool :=
  schedulesAAndBOaths && (if director then beforeMayor else beforePoliceDirector)

def section84DirectorMayAdministerOaths (inExerciseOfFunctions withinMunicipalTerritory : Bool) :
    Bool :=
  inExerciseOfFunctions && withinMunicipalTerritory

def section85RegisterComplies (keptByMunicipalClerkOrClerkTreasurer : Bool) : Bool :=
  keptByMunicipalClerkOrClerkTreasurer

inductive PoliceBylawSubject where
  | organizationAndEquipment
  | dutiesAndPowers
  | permissibleResidences
  | classesAndRanks
  | inspections

def section86BylawPermitted (_subject : PoliceBylawSubject)
    (consistentWithActAndGovernmentRegulations : Bool) : Bool :=
  consistentWithActAndGovernmentRegulations

def section86BylawTransmissionComplies (sentByClerkOrClerkTreasurerToMinister : Bool)
    (daysAfterComingIntoForce : Nat) : Bool :=
  sentByClerkOrClerkTreasurerToMinister && decide (daysAfterComingIntoForce ≤ 15)

inductive PoliceActText where
  | french
  | english
  deriving DecidableEq

def section87CouncilDecisionRequirementsMet (cause resolution serviceAsSummons : Bool)
    (votesFor councilMembers : Nat) : Bool :=
  cause && resolution && serviceAsSummons &&
    decide (votesFor ≤ councilMembers ∧ councilMembers < 2 * votesFor)

def section87RestrictionApplies (director otherMunicipalOfficerOutsideLabourCodeEmployeeDefinition :
    Bool) (monthsEmployedByMunicipality : Nat) : Bool :=
  director || (otherMunicipalOfficerOutsideLabourCodeEmployeeDefinition &&
    decide (6 ≤ monthsEmployedByMunicipality))

/-- The English second paragraph phrases the restriction as a direct prohibition. -/
def section87TextDoesNotBarDismissalOrPayReduction (version : PoliceActText)
    (director otherMunicipalOfficerOutsideLabourCodeEmployeeDefinition requirementsMet : Bool)
    (monthsEmployedByMunicipality : Nat) : Bool :=
  !section87RestrictionApplies director otherMunicipalOfficerOutsideLabourCodeEmployeeDefinition
    monthsEmployedByMunicipality ||
    (requirementsMet && (director || decide (version = .french)))

def section88ImmediateUnpaidSuspension (dismissalDecision : Bool) : Bool :=
  dismissalDecision

inductive MunicipalPoliceDecisionEffectEvent where
  | affectedPersonAcquiesced
  | judgmentOnContestation (dismissesContest : Bool)
  | contestationPeriodExpired

def section88TextSpecifiesEffectOnEvent (version : PoliceActText) :
    MunicipalPoliceDecisionEffectEvent → Bool
  | .affectedPersonAcquiesced | .contestationPeriodExpired => true
  | .judgmentOnContestation dismissesContest => dismissesContest || decide (version = .english)

def section89ContestFilingComplies (version : PoliceActText)
    (filedInCourtOfQuebecDistrictOfDomicile servedOnMinister : Bool)
    (daysAfterDecisionService noticeDaysBeforePresentation noticeDaysBeforeFiling : Nat) : Bool :=
  let noticeDays := if version = .french then noticeDaysBeforePresentation else noticeDaysBeforeFiling
  filedInCourtOfQuebecDistrictOfDomicile && servedOnMinister &&
    decide (daysAfterDecisionService ≤ 30 ∧ 10 ≤ noticeDays)

def section89PanelComplies (judges : Nat) : Bool := decide (judges = 3)

def section89CourtDecidesInLastInstance : Bool := true

def section89AdaptedCivilProcedureRulesAndInquiryPowersApply : Bool := true

def section89PanelMayOrderImprisonment : Bool := false

def section89SafeguardingOrderPermitted (judgesConsiderAppropriate : Bool) : Bool :=
  judgesConsiderAppropriate

inductive MunicipalPoliceContestDisposition where
  | confirm
  | quash
  | amend

def section89DispositionPermitted (_disposition : MunicipalPoliceContestDisposition) : Bool := true

def section89CostCompensationMayBeOrdered (contestationGranted : Bool) : Bool :=
  contestationGranted

def section89SalaryAndBenefitsRestorationMayBeOrdered
    (contestationGranted resolutionConcernedDismissal : Bool) : Bool :=
  contestationGranted && resolutionConcernedDismissal

def section89_1SpecializedForceHasJurisdiction (pursuingMission statutoryOffence inQuebec : Bool) :
    Bool :=
  pursuingMission && statutoryOffence && inQuebec

inductive SpecializedPoliceForce where
  | independentInvestigationsBureauUnder289_5
  | antiCorruptionActPoliceForceUnder8_4
  | other
  deriving DecidableEq

def section89_2IsSpecializedPoliceForce (force : SpecializedPoliceForce) : Bool :=
  decide (force ≠ .other)

end QuebecLaw.Police.MunicipalPoliceServicesAndGovernance
