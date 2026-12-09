namespace QuebecLaw.ConstructionLabour

inductive ConstructionUnionBallotSubject where
  | electionToManagement
  | strike
  | approvalOrRejectionOfDraftCollectiveAgreement
  | principalAssessment
  | otherAssessment

structure ConstructionUnionConstitutiveRules where
  requiresSecretBallotAndMajorityOfMembersPresentForListedDecisions : Bool
  protectsDissentWithoutPenalty : Bool
  requiresFinancialOfficersCommissionSecurity : Bool
  providesFreeDetailedFrenchYearEndFinancialStatement : Bool
  setsMeetingNoticeMethod : Bool
  setsSecretBallotProcedure : Bool
  setsReviewTermsAndFrequency : Bool
  setsMeetingQuorum : Bool
  applicableQuebecAffiliationNameAndStructure : Bool
  applicableCommitteeNamesCompositionAndRoles : Bool
  applicableElectedOfficerCountMandatesAndDurations : Bool
  applicableEmployeeNoticeOfOfficerNames : Bool

def section96ConstitutiveRulesComply (rules : ConstructionUnionConstitutiveRules) : Bool :=
  rules.requiresSecretBallotAndMajorityOfMembersPresentForListedDecisions &&
    rules.protectsDissentWithoutPenalty && rules.requiresFinancialOfficersCommissionSecurity &&
    rules.providesFreeDetailedFrenchYearEndFinancialStatement && rules.setsMeetingNoticeMethod &&
    rules.setsSecretBallotProcedure && rules.setsReviewTermsAndFrequency && rules.setsMeetingQuorum &&
    rules.applicableQuebecAffiliationNameAndStructure && rules.applicableCommitteeNamesCompositionAndRoles &&
    rules.applicableElectedOfficerCountMandatesAndDurations && rules.applicableEmployeeNoticeOfOfficerNames

def section96ListedDecisionComplies (_subject : ConstructionUnionBallotSubject)
    (meetingDulyCalled secretBallot : Bool) (votesFor membersPresent : Nat) : Bool :=
  meetingDulyCalled && secretBallot &&
    decide (votesFor ≤ membersPresent ∧ membersPresent < 2 * votesFor)

def section97ConstitutiveApprovalComplies
    (presentedAtMemberMeeting amendmentOnlyForSection96Paragraph2OrListedCorrections : Bool)
    (votesFor membersVoting : Nat) : Bool :=
  amendmentOnlyForSection96Paragraph2OrListedCorrections ||
    (presentedAtMemberMeeting && decide (votesFor ≤ membersVoting ∧ membersVoting < 2 * votesFor))

def section97ReviewIntervalComplies (prescribedIntervalYears yearsSinceLastReview : Nat) : Bool :=
  decide (0 < prescribedIntervalYears ∧ prescribedIntervalYears ≤ 5 ∧
    yearsSinceLastReview ≤ prescribedIntervalYears)

def section97_1SecretBallotDurationComplies (subject : ConstructionUnionBallotSubject)
    (votingHours : Nat) : Bool :=
  match subject with
  | .otherAssessment => true
  | _ => decide (12 ≤ votingHours)

def section97_2PrincipalAssessmentAuthorized (secretBallot : Bool)
    (votesFor membersVoting : Nat) : Bool :=
  secretBallot && decide (votesFor ≤ membersVoting ∧ membersVoting < 2 * votesFor)

def section97_3MeetingNoticeComplies (statesDate time place agenda sentToEachMember : Bool) :
    Bool :=
  statesDate && time && place && agenda && sentToEachMember

def section98SolicitationProhibited
    (onBehalfOfEmployeeAssociation duringWorkingHours solicitsEmployeeToJoinAssociation : Bool) :
    Bool :=
  onBehalfOfEmployeeAssociation && duringWorkingHours && solicitsEmployeeToJoinAssociation

def section99WorkplaceMemberMeetingProhibited
    (employeeAssociationMeetingAtWorkplace employerConsents : Bool) : Bool :=
  employeeAssociationMeetingAtWorkplace && !employerConsents

def section100EmployerSideInterferenceProhibited
    (employerRecognizedClientOrAgentOfEmployerEmployerAssociationOrRecognizedClient
      seeksDominationObstructionFinancingOrParticipationInEmployeeAssociation : Bool) : Bool :=
  employerRecognizedClientOrAgentOfEmployerEmployerAssociationOrRecognizedClient &&
    seeksDominationObstructionFinancingOrParticipationInEmployeeAssociation

def section100EmployeeSideInterferenceProhibited
    (employeeAssociationOrAgent belongsToEmployersAssociation
      seeksDominationObstructionFinancingOrParticipationInEmployersAssociation : Bool) : Bool :=
  employeeAssociationOrAgent &&
    (belongsToEmployersAssociation || seeksDominationObstructionFinancingOrParticipationInEmployersAssociation)

inductive AssociationRightImpact where
  | infringeFreedomOfAssociation
  | penalizeUnionChoiceOrMembership
  | compelJoiningAbstainingOrLeavingAssociationOrOffice
  | penalizeExerciseOfRightUnderAct
  | induceToForfeitRightUnderAct
  | other
  deriving DecidableEq

inductive AssociationInterferenceConduct where
  | intimidationThreatCoercionDiscriminationOrReprisal
  | refusesEmploymentDismissesOrThreatensDismissal
  | disciplineWorkloadReductionDemotionDenialOfNormalPromotionOrPreferentialTransferOrAssignment
  | pressuresThirdPartyToCommitProhibitedAction
  | other
  deriving DecidableEq

def section101ConductProhibited (conduct : AssociationInterferenceConduct)
    (aimOrEffect : AssociationRightImpact) : Bool :=
  decide (conduct ≠ .other ∧ aimOrEffect ≠ .other)

def section101_1EmploymentReferenceProhibited
    (employeeAssociation makesReferenceForEmployeeItRepresents arbitraryOrDiscriminatory : Bool) :
    Bool :=
  employeeAssociation && makesReferenceForEmployeeItRepresents && arbitraryOrDiscriminatory

def section102NonmembershipDiscriminationProhibited
    (employeeAssociation discriminatedAgainstEmployee solelyBecauseAbstainedFromJoiningAnyAssociation :
      Bool) : Bool :=
  employeeAssociation && discriminatedAgainstEmployee && solelyBecauseAbstainedFromJoiningAnyAssociation

def section104MembershipRefusalProhibited
    (employeeAssociationRefusedEmployeeMembership becauseEmployeeWasNotHiredThroughAssociation :
      Bool) : Bool :=
  employeeAssociationRefusedEmployeeMembership && becauseEmployeeWasNotHiredThroughAssociation

inductive AssociationComplaintTrigger where
  | actOccurred
  | complainantBecameAware

def section105ComplaintTimely (_trigger : AssociationComplaintTrigger)
    (interestedPerson complaintConcernsChapter filedWithAdministrativeLabourTribunal : Bool)
    (daysAfterApplicableTrigger : Nat) : Bool :=
  interestedPerson && complaintConcernsChapter && filedWithAdministrativeLabourTribunal &&
    decide (daysAfterApplicableTrigger ≤ 15)

def section106RespondentBearsGoodAndSufficientReasonBurden
    (tribunalSatisfiedComplainantExercisingChapterRight : Bool) : Bool :=
  tribunalSatisfiedComplainantExercisingChapterRight

def section107AdaptedLabourCodeRemedyRulesApply (complaintUnderSection105 : Bool) : Bool :=
  complaintUnderSection105

def section107Section15aIndemnityMayBindNonEmployer (section15aIndemnityOrder : Bool) : Bool :=
  section15aIndemnityOrder

def section107PunitiveDamagesAvailable (personOrAssociationContravenedChapter : Bool) : Bool :=
  personOrAssociationContravenedChapter

def section107ReinstatementWithBenefitsMayBeOrdered
    (representativeOrEmployeeAssociation employeeIllegallyDeprivedOfMembershipAdvantages : Bool) :
    Bool :=
  representativeOrEmployeeAssociation && employeeIllegallyDeprivedOfMembershipAdvantages

def section107OtherOrderAvailable (tribunalConsidersAppropriate : Bool) : Bool :=
  tribunalConsidersAppropriate

inductive LabourReferralLicenceHolder where
  | listedSection1Paragraph1AThroughC_2Association
  | employeeAssociationAffiliatedWithRepresentativeAssociation
  | indigenousEntityWithChapterIIIDivisionI_1Agreement
  | kativikRegionalGovernment
  | creeNationGovernment
  | eeyouIstcheeJamesBayRegionalGovernment
  | other
  deriving DecidableEq

def section107_1LicenceHolderEligible (holder : LabourReferralLicenceHolder) : Bool :=
  decide (holder ≠ .other)

def section107_1ReferralServiceProvisionPermitted
    (holder : LabourReferralLicenceHolder) (holdsBureauIssuedLicence : Bool) : Bool :=
  section107_1LicenceHolderEligible holder && holdsBureauIssuedLicence

def section107_1AgentDeemedToActForAssociation
    (officerEmployeeRepresentativeBusinessAgentOrSiteSteward conductsReferralActivities : Bool) :
    Bool :=
  officerEmployeeRepresentativeBusinessAgentOrSiteSteward && conductsReferralActivities

def section107_1DeemedAssociation (holder : LabourReferralLicenceHolder) : Bool :=
  match holder with
  | .indigenousEntityWithChapterIIIDivisionI_1Agreement | .kativikRegionalGovernment |
    .creeNationGovernment | .eeyouIstcheeJamesBayRegionalGovernment => true
  | _ => false

def section107_2CommissionReferralParticipationPermitted
    (licensed withinSection123Paragraph1Subparagraph8_6Regulation : Bool) : Bool :=
  licensed && withinSection123Paragraph1Subparagraph8_6Regulation

def section107_3LicenceApplicationQualifies
    (noOfficerOrRepresentativeDisqualifyingConvictionInPriorFiveYears
      meetsOtherSection123Paragraph1Subparagraph8_7RegulatoryConditions : Bool) : Bool :=
  noOfficerOrRepresentativeDisqualifyingConvictionInPriorFiveYears &&
    meetsOtherSection123Paragraph1Subparagraph8_7RegulatoryConditions

def section107_3DisqualifyingOffence
    (section26Offence penalOrCriminalOffenceBureauConsidersConnected : Bool) : Bool :=
  section26Offence || penalOrCriminalOffenceBureauConsidersConnected

def section107_4BureauName : String := "Bureau des permis de service de référence de main-d’œuvre"

def section107_4BureauWithinMinistryOfLabour : Bool := true

def section107_5BureauFunctionsComply (administersLicensing receivesAndProcessesReferralComplaints :
    Bool) : Bool :=
  administersLicensing && receivesAndProcessesReferralComplaints

def section107_5BureauMustSendRelevantInformation
    (believesPlacementOrReferralOffenceUnderAct informationConsideredRelevant : Bool) : Bool :=
  believesPlacementOrReferralOffenceUnderAct && informationConsideredRelevant

def section107_6CommissionExpenseObligationComplies
    (paidBureauExpensesIncludingSalaries followsGovernmentAmountsAndTerms : Bool) : Bool :=
  paidBureauExpensesIncludingSalaries && followsGovernmentAmountsAndTerms

def section107_7ReferralServiceName : String :=
  "Service de référence de main-d’œuvre de l’industrie de la construction"

def section107_7AutomaticRegistration (employee holdsValidCompetencyCertificateOrExemption : Bool) :
    Bool :=
  employee && holdsValidCompetencyCertificateOrExemption

def section107_7EmployeeAvailabilityReportingComplies
    (informedServiceOfAvailability keptInformationCurrent underPrescribedTermsAndProcedure :
      Bool) : Bool :=
  informedServiceOfAvailability && keptInformationCurrent && underPrescribedTermsAndProcedure

def section107_7CommissionAvailabilityPublicationComplies
    (madeAvailableToCoveredEmployers addedTrainingHistoryAndOtherRelevantAvailableInformation :
      Bool) : Bool :=
  madeAvailableToCoveredEmployers && addedTrainingHistoryAndOtherRelevantAvailableInformation

def section107_7CoveredEmployer (definedInSection123Paragraph1Subparagraph8_6Regulation
    withinSituationDeterminedByRegulation : Bool) : Bool :=
  definedInSection123Paragraph1Subparagraph8_6Regulation && withinSituationDeterminedByRegulation

def section107_8NeedDeclarationRequired (employerNeedsLabourForConstruction : Bool) : Bool :=
  employerNeedsLabourForConstruction

def section107_8MayAccessDeclaredNeeds (commission licensedAssociation : Bool) : Bool :=
  commission || licensedAssociation

def section107_8AssociationMayProvideCandidate
    (licensedAssociation throughService candidateQualified : Bool) : Bool :=
  licensedAssociation && throughService && candidateQualified

def section107_9HiringCompliesWithDeclaration (priorDeclarationMade : Bool)
    (declaredNeedCount candidatesToHire : Nat) : Bool :=
  priorDeclarationMade && decide (candidatesToHire ≤ declaredNeedCount)

def section107_9MustHireCandidateReferredByService : Bool := false

def section107_9DirectReferralRequestProhibited
    (asksSection107_1AssociationToReferCandidate : Bool) : Bool :=
  asksSection107_1AssociationToReferCandidate

def section107_10HiringNumberRequirementComplies
    (commissionAssignedNumberForEachCandidate obtainedBeforeHiring followedRegulatoryProcedure :
      Bool) : Bool :=
  commissionAssignedNumberForEachCandidate && obtainedBeforeHiring && followedRegulatoryProcedure

def section107_10CommissionMustAssignNumber
    (verifiedEmployersApplication regulatoryConditionsMet : Bool) : Bool :=
  verifiedEmployersApplication && regulatoryConditionsMet

inductive ConstructionEmploymentEvent where
  | hiring
  | dismissal
  | layoff
  | departure

def section107_11EmploymentEventNoticeComplies (_event : ConstructionEmploymentEvent)
    (notifiedCommission underSection123_1Paragraph1Subparagraph13Regulation : Bool) : Bool :=
  notifiedCommission && underSection123_1Paragraph1Subparagraph13Regulation

end QuebecLaw.ConstructionLabour
