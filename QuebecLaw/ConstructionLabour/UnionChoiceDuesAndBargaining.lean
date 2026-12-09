import QuebecLaw.ConstructionLabour.DefinitionsAndCommissionBoard

namespace QuebecLaw.ConstructionLabour

/-- Exact percentage, represented as numerator and denominator before rounding. -/
def section35RepresentativenessPercent (votesForAssociation totalEmployeesVoting : Nat) :
    Option (Nat × Nat) :=
  if 0 < totalEmployeesVoting && votesForAssociation ≤ totalEmployeesVoting then
    some (100 * votesForAssociation, totalEmployeesVoting)
  else none

def section35_2ChoiceAvailable
    (employeeAbsentFromSection30List withinSection32Month compliesWithGovernmentProcedure
      choosesSection29PublishedAssociation : Bool) : Bool :=
  employeeAbsentFromSection30List && withinSection32Month && compliesWithGovernmentProcedure &&
    choosesSection29PublishedAssociation

def section35_2LastChoiceMaintainedForSection38
    (eligibleToChoose didNotExerciseRight lastChoiceWasAmongPublishedAssociations : Bool) : Bool :=
  eligibleToChoose && didNotExerciseRight && lastChoiceWasAmongPublishedAssociations

def section35_2CommissionListDeliveryComplies
    (listIncludesAllEligibleEmployees sentToSection29Associations : Bool) (daysBeforePoll : Nat) :
    Bool :=
  listIncludesAllEligibleEmployees && sentToSection29Associations && decide (15 ≤ daysBeforePoll)

def section35_3PresumptionContinues
    (presumptionUnderSection32Paragraph3Or35_2 section28AssociationNotPublishedForLatestPoll :
      Bool) (currentDate lastDayOfTwentyFirstMonthBeforeExpiry : Nat) : Bool :=
  presumptionUnderSection32Paragraph3Or35_2 &&
    (!section28AssociationNotPublishedForLatestPoll ||
      decide (currentDate ≤ lastDayOfTwentyFirstMonthBeforeExpiry))

def section35_3NewChoiceRequired (deemedChoiceOfUnpublishedAssociationUntilCutoff : Bool) : Bool :=
  deemedChoiceOfUnpublishedAssociationUntilCutoff

def section35_3NewChoiceComplies
    (inSection32MonthOrOtherPrescribedTime followedGovernmentProcedure
      notifiedCommissionOfPublishedAssociationChoice : Bool) : Bool :=
  inSection32MonthOrOtherPrescribedTime && followedGovernmentProcedure &&
    notifiedCommissionOfPublishedAssociationChoice

def section35_4CommissionNoticeRequired (choiceMadeUnder35_2Or35_3 : Bool) : Bool :=
  choiceMadeUnder35_2Or35_3

def section36UnionCardRequired (employeeOnSection33List choiceCommunicatedUnder35_2Or35_3 : Bool) :
    Bool :=
  employeeOnSection33List || choiceCommunicatedUnder35_2Or35_3

def section36UnionCardContentsComply (employeeName identificationNumber chosenAssociation
    effectiveAndExpiryDates : Bool) : Bool :=
  employeeName && identificationNumber && chosenAssociation && effectiveAndExpiryDates

def section36UnionCardEffectiveDate (firstDayInPeriodCoveredByTwentiethMonthReport : Nat) : Nat :=
  firstDayInPeriodCoveredByTwentiethMonthReport

def section36_1NewEntrantCardMayIssue
    (intendsToStartAsConstructionEmployee choiceMadeUnderCommissionProcedure
      choosesSection29PublishedAssociation : Bool) : Bool :=
  intendsToStartAsConstructionEmployee && choiceMadeUnderCommissionProcedure &&
    choosesSection29PublishedAssociation

def section36_1CardEffectiveDate (issueDate : Nat) : Nat := issueDate

def section36_1AssociationNotificationRequired (newEntrantCardIssued : Bool) : Bool :=
  newEntrantCardIssued

def section37CardAssociationDeemedLastActualChoice
    (cardShowsAssociationChosenOrDeemedChosenUnderChapter section35_3LimitExpired
      cardReplacedToShowNewChoice : Bool) : Bool :=
  cardShowsAssociationChosenOrDeemedChosenUnderChapter && !section35_3LimitExpired &&
    !cardReplacedToShowNewChoice

def section38AdvanceDeductionAuthorized (employeeChoseAssociationUnderChapter : Bool) : Bool :=
  employeeChoseAssociationUnderChapter

def section38AssessmentAmount (principalAssessment : Nat) (applicableOptionalAssessment : Option Nat) :
    Nat :=
  principalAssessment + applicableOptionalAssessment.getD 0

def section38EmployerRemittanceComplies
    (employeeChoseAssociationUnderChapter remittedToCommissionWithMonthlyReport : Bool) : Bool :=
  !employeeChoseAssociationUnderChapter || remittedToCommissionWithMonthlyReport

def section38CommissionRemittanceComplies
    (sentAssessmentsToRepresentativeAssociations sentNominalRoll : Bool) : Bool :=
  sentAssessmentsToRepresentativeAssociations && sentNominalRoll

inductive UnionAssessmentOrganization where
  | section1AOrBAssociationOrAffiliatedEmployeeAssociation
  | csdCsnOrFtq
  | other
  deriving DecidableEq

inductive OptionalAssessmentActivity where
  | coveredLegalChallengeOrContribution
      (representsEmployeeInApplyingCollectiveAgreementOrSubstitute raisedAsDefence : Bool)
  | advertisingCampaign (intendedForMembers : Bool)
      (partisanPolitical concernsCoveredChallenge unrelatedToEmploymentTermsOrAgreement : Bool)
  | participationInSocialMovement
      (partisanPolitical concernsCoveredChallenge unrelatedToEmploymentTermsOrAgreement : Bool)
  | other

def section38_1OptionalAssessmentRequired (organization : UnionAssessmentOrganization)
    (financedByUnionAssessments charitableContribution organizationFormationOrManagementRightsOrDuties :
      Bool) (activity : OptionalAssessmentActivity) : Bool :=
  let campaignOrMovementCovered :=
    !charitableContribution &&
      !(decide (organization = .section1AOrBAssociationOrAffiliatedEmployeeAssociation) &&
        organizationFormationOrManagementRightsOrDuties)
  decide (organization ≠ .other) && financedByUnionAssessments &&
    match activity with
    | .coveredLegalChallengeOrContribution representsEmployee raisedAsDefence =>
        !representsEmployee && !raisedAsDefence
    | .advertisingCampaign forMembers political challenge unrelated =>
        campaignOrMovementCovered && !forMembers && (political || challenge || unrelated)
    | .participationInSocialMovement political challenge unrelated =>
        campaignOrMovementCovered && (political || challenge || unrelated)
    | .other => false

def section38_1RelatedExpenditureRequiresOptionalFunds
    (coveredActivity relatedExpenditureFinancedByUnionAssessments : Bool) : Bool :=
  coveredActivity && relatedExpenditureFinancedByUnionAssessments

def section38_2AnnualMemberPresentationComplies
    (presentedAtMeetingDuringYear statesProposedOptionalAmount statesAllocationToBothCategories
      statesPlannedTransfersAndPrincipalOptionalSharesIfApplicable : Bool) : Bool :=
  presentedAtMeetingDuringYear && statesProposedOptionalAmount && statesAllocationToBothCategories &&
    statesPlannedTransfersAndPrincipalOptionalSharesIfApplicable

def section38_2MemberVotingDocumentComplies
    (accessibleByMeetingDay remainsAccessibleAtLeastOneYear summarizesPresentation
      statesVotingProcedureAndTime : Bool) : Bool :=
  accessibleByMeetingDay && remainsAccessibleAtLeastOneYear && summarizesPresentation &&
    statesVotingProcedureAndTime

def section38_3OptionalAssessmentAuthorized
    (eligibleAssociation annualSecretBallot : Bool)
    (daysAfterPresentation votingHours votesFor votesCastByMembers : Nat) : Bool :=
  eligibleAssociation && annualSecretBallot &&
    decide (daysAfterPresentation ≤ 30 ∧ 12 ≤ votingHours ∧
      votesFor ≤ votesCastByMembers ∧ votesCastByMembers < 2 * votesFor)

def section38_3AuthorizationEffectiveDate (presentationDate : Nat) : Nat := presentationDate

def section38_3AuthorizationAppliesToAllEmployeesRegardlessOfHiringDate
    (authorizedUnderSection38_3 : Bool) : Bool :=
  authorizedUnderSection38_3

def section39ConstructionEmploymentPermitted
    (usesOrAssignsPersonSubjectToActAsEmployeeForConstruction
      holdsValidCardNamingSection28Association : Bool) : Bool :=
  !usesOrAssignsPersonSubjectToActAsEmployeeForConstruction || holdsValidCardNamingSection28Association

def section40EmployerMembershipAndRemittanceComply
    (constructionEmployer associationMember assessmentSentToCommissionWithMonthlyReport : Bool) :
    Bool :=
  !constructionEmployer || (associationMember && assessmentSentToCommissionWithMonthlyReport)

def section40CommissionRemittanceComplies (assessmentsAndNominalRollSentToEmployersAssociation :
    Bool) : Bool :=
  assessmentsAndNominalRollSentToEmployersAssociation

def section40AssessmentAllocationComplies (commonPartOnEmployersAssociationBasisIfAny
    sectorPartOnSectorAssociationBasisAndSentToSectorIfAny : Bool) : Bool :=
  commonPartOnEmployersAssociationBasisIfAny && sectorPartOnSectorAssociationBasisAndSentToSectorIfAny

inductive EmployerBargainingAgent where
  | employersAssociation
  | sectorBasedAssociation
  deriving DecidableEq

def section41DesignatedAgent (matterUnderSection61_1 validSectorMandateForOtherMatter : Bool) :
    EmployerBargainingAgent :=
  if matterUnderSection61_1 || validSectorMandateForOtherMatter then .employersAssociation
  else .sectorBasedAssociation

def section41Section61_1AgencyDutiesComply
    (receivedMandatesFromSectorAssociations providesLabourRelationsAssistance : Bool) : Bool :=
  receivedMandatesFromSectorAssociations && providesLabourRelationsAssistance

def section41EmploymentConditionMayBeNegotiated
    (onlyConcernsMembersOfOneRepresentativeAssociation thatAssociationApproved : Bool) : Bool :=
  !onlyConcernsMembersOfOneRepresentativeAssociation || thatAssociationApproved

def section41_1DistributionAndInformationComply
    (distributedShareUnderChosenProportionAndBasis sharedAllRelevantParticipantInformation : Bool) :
    Bool :=
  distributedShareUnderChosenProportionAndBasis && sharedAllRelevantParticipantInformation

structure EmployerAssociationBylawContents where
  setsLabourRelationsMeetingNoticeMethod : Bool
  grantsQualifiedEmployersParticipationAndSpeechWithoutPenalty : Bool
  specifiesBallotMajority : Bool
  specifiesHoursBasedVoteWeightsIfSectorChooses : Bool
  requiresFinancialOfficersCommissionSecurity : Bool
  grantsQualifiedMembersFreeDetailedYearEndStatements : Bool

def section41_2BylawContentsComply (contents : EmployerAssociationBylawContents) : Bool :=
  contents.setsLabourRelationsMeetingNoticeMethod &&
    contents.grantsQualifiedEmployersParticipationAndSpeechWithoutPenalty &&
    contents.specifiesBallotMajority && contents.specifiesHoursBasedVoteWeightsIfSectorChooses &&
    contents.requiresFinancialOfficersCommissionSecurity &&
    contents.grantsQualifiedMembersFreeDetailedYearEndStatements

def section41_2EmployerEligibleToParticipate
    (employersAssociationMember declaredSectorHoursInSection44_1PeriodAndReports : Bool) : Bool :=
  employersAssociationMember && declaredSectorHoursInSection44_1PeriodAndReports

def section41_2_1RecognizedClientConsultationRequired (sector : ConstructionSector)
    (atOrAfterFirstDayOfTwelfthMonthBeforeSection47Expiry : Bool) : Bool :=
  decide (sector ≠ .residential) && atOrAfterFirstDayOfTwelfthMonthBeforeSection47Expiry

def section41_2_1ClientCommentsBindAssociation : Bool := false

def section41_3RepresentativeAssociationMayNegotiate
    (representativeAssociation agreementAppliesToEmployeesRepresented : Bool) : Bool :=
  representativeAssociation && agreementAppliesToEmployeesRepresented

def section41_4AgreedProtocolAppliesAlongsideSection42_1 (representativeAssociationsAgree : Bool) :
    Bool :=
  representativeAssociationsAgree

def section41_4NoticeComplies
    (associationsAsWholeNotifiedMinisterOfAgreement : Bool)
    (monthsBeforeSection42NoticeDate : Nat) : Bool :=
  associationsAsWholeNotifiedMinisterOfAgreement && decide (7 ≤ monthsBeforeSection42NoticeDate)

def section41_4MinisterMustAppointProtocolArbitrator (timelyJointProtocolNoticeGiven : Bool) :
    Bool :=
  !timelyJointProtocolNoticeGiven

def section41_4ArbitrationComplies
    (adaptedCitedLabourCodeProvisionsApplied priorProtocolsConsideredIfAvailable : Bool) : Bool :=
  adaptedCitedLabourCodeProvisionsApplied && priorProtocolsConsideredIfAvailable

def section41_4ArbitralProtocolModificationPermitted (partiesAgreedToModification : Bool) : Bool :=
  partiesAgreedToModification

end QuebecLaw.ConstructionLabour
