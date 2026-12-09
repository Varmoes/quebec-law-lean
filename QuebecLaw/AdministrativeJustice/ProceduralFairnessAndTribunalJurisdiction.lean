namespace QuebecLaw.AdministrativeJustice

inductive AdministrativeJusticeObjective where
  | affirmSpecificCharacter
  | quality
  | promptness
  | accessibility
  | safeguardFundamentalRights
  deriving DecidableEq

def section1Objectives : List AdministrativeJusticeObjective :=
  [.affirmSpecificCharacter, .quality, .promptness, .accessibility, .safeguardFundamentalRights]

inductive AdministrativeDecisionFunction where
  | administrative
  | adjudicative

def section1GeneralProcedureApplies (_function : AdministrativeDecisionFunction)
    (individualDecisionInRespectOfCitizen : Bool) : Bool :=
  individualDecisionInRespectOfCitizen

def section1SupplementaryProcedureApplies (necessary specialRulesEstablishedByLawOrUnderIt :
    Bool) : Bool :=
  necessary && specialRulesEstablishedByLawOrUnderIt

def section1AdministrativeJusticeCouncilInstituted : Bool := true

def section2FairnessDutyApplies
    (administrationIndividualDecisionInRespectOfCitizen pursuantToLegalNormsOrStandards : Bool) :
    Bool :=
  administrationIndividualDecisionInRespectOfCitizen && pursuantToLegalNormsOrStandards

def section3WithinAdministration (governmentDepartmentOrBody
    personnelAppointedUnderPublicServiceAct : Bool) (membersGovernmentOrMinisterAppointed totalMembers :
      Nat) : Bool :=
  governmentDepartmentOrBody && personnelAppointedUnderPublicServiceAct &&
    decide (membersGovernmentOrMinisterAppointed ≤ totalMembers ∧
      totalMembers < 2 * membersGovernmentOrMinisterAppointed)

structure FairAdministrativeProcess where
  compliesWithLegislativeAdministrativeAndOtherLegalRules : Bool
  simpleFlexibleAndNonformalistic : Bool
  respectfulPrudentAndPrompt : Bool
  ethicalDisciplinaryAndGoodFaithRequirementsMet : Bool
  opportunityToProvideUsefulInformationAndCompleteFileIfNeeded : Bool
  decidedDiligently : Bool
  communicatedClearlyAndConciselyWithContactInformation : Bool
  directivesCompliantAndAvailableForConsultation : Bool

def section4AdministrativeProcessComplies (process : FairAdministrativeProcess) : Bool :=
  process.compliesWithLegislativeAdministrativeAndOtherLegalRules &&
    process.simpleFlexibleAndNonformalistic && process.respectfulPrudentAndPrompt &&
    process.ethicalDisciplinaryAndGoodFaithRequirementsMet &&
    process.opportunityToProvideUsefulInformationAndCompleteFileIfNeeded &&
    process.decidedDiligently && process.communicatedClearlyAndConciselyWithContactInformation &&
    process.directivesCompliantAndAvailableForConsultation

inductive PriorNoticeDecisionKind where
  | orderToDoOrRefrain
  | unfavourablePermitLicenceOrSimilarAuthorizationDecision
  | other
  deriving DecidableEq

def section5PriorNoticeExceptionApplies
    (urgent preventsIrreparableHarmToPersonsPropertyOrEnvironment legallyAuthorizedToReexamineOrReview :
      Bool) : Bool :=
  (urgent || preventsIrreparableHarmToPersonsPropertyOrEnvironment) &&
    legallyAuthorizedToReexamineOrReview

def section5PriorProcessComplies (kind : PriorNoticeDecisionKind)
    (exceptionApplies informedOfIntentionAndReasons informedOfApplicableComplaintOrObjectionSubstance
      allowedObservationsAndDocumentsWhereNecessary : Bool) : Bool :=
  decide (kind = .other) || exceptionApplies ||
    (informedOfIntentionAndReasons && informedOfApplicableComplaintOrObjectionSubstance &&
      allowedObservationsAndDocumentsWhereNecessary)

def section6DecisionMustBePostponed
    (prospectiveUnfavourableIndemnityOrBenefitDecision receivedAuthorityContactInformation
      fileContainsAllUsefulInformation : Bool) : Bool :=
  prospectiveUnfavourableIndemnityOrBenefitDecision &&
    (!receivedAuthorityContactInformation || !fileContainsAllUsefulInformation)

def section6PostponementComplies
    (postponementRequired waitedToContactCitizenAndOfferOpportunityToCompleteFile : Bool) : Bool :=
  !postponementRequired || waitedToContactCitizenAndOfferOpportunityToCompleteFile

def section6ReviewRightNoticeComplies
    (communicatingUnfavourableIndemnityOrBenefitDecision rightToReviewApplies
      informsOfRightAndDeadline : Bool) : Bool :=
  !(communicatingUnfavourableIndemnityOrBenefitDecision && rightToReviewApplies) ||
    informsOfRightAndDeadline

def section7ReviewParticipationComplies
    (reexaminedOrReviewedAtCitizensRequest opportunityForObservationsAndDocumentsIfNeeded : Bool) :
    Bool :=
  !reexaminedOrReviewedAtCitizensRequest || opportunityForObservationsAndDocumentsIfNeeded

def section8UnfavourableDecisionReasonsAndRecourseComply
    (unfavourableDecision gaveReasons nonjudicialRecourseAvailable indicatedRecourseAndTimeLimits :
      Bool) : Bool :=
  !unfavourableDecision || (gaveReasons &&
    (!nonjudicialRecourseAvailable || indicatedRecourseAndTimeLimits))

def section9ImpartialityDutyApplies
    (administrativeBodyAdjudicatesDisputeBetweenCitizenAndAdministrativeOrDecentralizedAuthority :
      Bool) : Bool :=
  administrativeBodyAdjudicatesDisputeBetweenCitizenAndAdministrativeOrDecentralizedAuthority

def section10HearingComplies (opportunityForPartiesToBeHeard publicHearing
    bodyOrderedInCamera necessaryToMaintainPublicOrder : Bool) : Bool :=
  opportunityForPartiesToBeHeard &&
    (publicHearing || (bodyOrderedInCamera && necessaryToMaintainPublicOrder))

def section11HearingConductComplies
    (withinLaw flexible ensuresSubstantiveLawRenderedEffective : Bool) : Bool :=
  withinLaw && flexible && ensuresSubstantiveLawRenderedEffective

def section11MayApplyOrdinaryCivilEvidenceRules : Bool := true

def section11EvidenceMustBeRejected
    (obtainedInViolationOfFundamentalRights useCouldDiscreditAdministrationOfJustice
      obtainedInViolationOfProfessionalSecrecy : Bool) : Bool :=
  obtainedInViolationOfProfessionalSecrecy ||
    (obtainedInViolationOfFundamentalRights && useCouldDiscreditAdministrationOfJustice)

structure AdjudicativeParticipation where
  measuresCircumscribeIssues : Bool
  promotesReconciliationWhereExpedient : Bool
  opportunityToProveFactsAndPresentArguments : Bool
  fairImpartialAssistanceWhereNecessary : Bool
  allowsLegallyAuthorizedAssistanceOrRepresentation : Bool

def section12ParticipationComplies (process : AdjudicativeParticipation) : Bool :=
  process.measuresCircumscribeIssues && process.promotesReconciliationWhereExpedient &&
    process.opportunityToProveFactsAndPresentArguments && process.fairImpartialAssistanceWhereNecessary &&
    process.allowsLegallyAuthorizedAssistanceOrRepresentation

def section13DecisionCommunicationComplies (clearAndConcise communicatedToPartiesAndOtherLegalRecipients
    decisionTerminatesMatter writtenAndReasoned : Bool) : Bool :=
  clearAndConcise && communicatedToPartiesAndOtherLegalRecipients &&
    (!decisionTerminatesMatter || writtenAndReasoned)

def section14TribunalName : String := "Tribunal administratif du Québec"

def section14TribunalJurisdiction
    (proceedingAgainstAdministrativeOrDecentralizedAuthority caseProvidedByLaw : Bool) : Bool :=
  proceedingAgainstAdministrativeOrDecentralizedAuthority && caseProvidedByLaw

def section14TribunalJurisdictionExclusive (tribunalHasJurisdiction contraryLaw : Bool) : Bool :=
  tribunalHasJurisdiction && !contraryLaw

def section15MayDecideQuestionOfLawOrFact (necessaryForExerciseOfJurisdiction : Bool) : Bool :=
  necessaryForExerciseOfJurisdiction

inductive AdministrativeContestationDisposition where
  | confirm
  | vary
  | quash
  | makeDecisionThatShouldHaveBeenMade

def section15ContestationDispositionPermitted (isContestationOfDecision : Bool)
    (disposition : AdministrativeContestationDisposition) (substitutionAppropriate : Bool) :
    Bool :=
  isContestationOfDecision &&
    match disposition with
    | .makeDecisionThatShouldHaveBeenMade => substitutionAppropriate
    | _ => true

def section16TribunalSeatComplies (withinVilleDeQuebec placeDeterminedByGovernment
    gazetteAddressNoticePublished : Bool) : Bool :=
  withinVilleDeQuebec && placeDeterminedByGovernment && gazetteAddressNoticePublished

inductive AdministrativeTribunalDivision where
  | socialAffairs
  | immovableProperty
  | territoryAndEnvironment
  | economicAffairs
  deriving DecidableEq, Repr

def section17Divisions : List AdministrativeTribunalDivision :=
  [.socialAffairs, .immovableProperty, .territoryAndEnvironment, .economicAffairs]

inductive SocialAffairsProceeding where
  | incomeSecurityOrSupportSocialAidOrAllowances
  | protectionOfPersonWhoseMentalStatePresentsDanger
  | healthAndSocialServices
  | pensionPlans
  | compensation
  | immigration
  | other
  deriving DecidableEq

def section18SocialAffairsJurisdiction (subject : SocialAffairsProceeding)
    (proceedingListedInScheduleI : Bool) : Bool :=
  proceedingListedInScheduleI && decide (subject ≠ .other)

def section19CriminalCodeReviewBoardJurisdiction
    (notCriminallyResponsibleVerdictDueToMentalDisorder foundUnfitToStandTrial : Bool) : Bool :=
  notCriminallyResponsibleVerdictDueToMentalDisorder || foundUnfitToStandTrial

def section19ReviewBoardProcedureComplies (followedCriminalCode : Bool) : Bool :=
  followedCriminalCode

def section19ReviewBoardChairAuthority (responsibleDivisionVicePresident
    otherDivisionMemberDesignatedByGovernment : Bool) : Bool :=
  responsibleDivisionVicePresident || otherDivisionMemberDesignatedByGovernment

def section20IncomeSupportSocialAidAndAllowanceJurisdiction (proceedingUnderScheduleISection1 : Bool) :
    Bool :=
  proceedingUnderScheduleISection1

inductive PhysicianRequiredProceeding where
  | familyBenefits28ChildDisabilityUnderSection11
  | familyAssistance118HealthConstraintsUnder53Paragraph1Or70
  | saaq16_4VehicleAdaptationForPersonWithDisability
  | taxation1029_8_61_41ChildEligibilityUnder1029_8_61_19Or19_1Paragraph1
  | other
  deriving DecidableEq

def section21PanelComplies (proceeding : PhysicianRequiredProceeding)
    (memberCount advocateOrNotaryCount : Nat) (otherMemberIsPhysician : Bool) : Bool :=
  decide (memberCount = 2 ∧ advocateOrNotaryCount = 1) &&
    (decide (proceeding = .other) || otherMemberIsPhysician)

def section22ConfinementMatterWithinSocialAffairsJurisdiction
    (proceedingUnderScheduleISection2 concernsContinuedConfinementOrDecisionAboutConfinedPersonUnderAct :
      Bool) : Bool :=
  proceedingUnderScheduleISection2 && concernsContinuedConfinementOrDecisionAboutConfinedPersonUnderAct

def section22_1ConfinementPanelComplies (members : Nat)
    (includesAdvocateOrNotary includesPsychiatrist includesSocialWorkerOrPsychologist : Bool) :
    Bool :=
  decide (members = 3) && includesAdvocateOrNotary && includesPsychiatrist &&
    includesSocialWorkerOrPsychologist

end QuebecLaw.AdministrativeJustice
