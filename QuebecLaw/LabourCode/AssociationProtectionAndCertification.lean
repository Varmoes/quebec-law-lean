namespace QuebecLaw.LabourCode

def section6WorkplaceMeetingPermitted (certified employerConsented : Bool) : Bool :=
  certified && employerConsented

def section9MiningSiteAccessRequired
    (employeesLiveOnControlledLands tribunalPermitUnder138 stateLandRulesAllowAccess : Bool) :
    Bool :=
  employeesLiveOnControlledLands && tribunalPermitUnder138 && stateLandRulesAllowAccess

def section9OperatorFoodAndShelterComply
    (qualifyingRepresentative foodAndShelterProvided atCurrentEmployeePrice : Bool) : Bool :=
  !qualifyingRepresentative || (foodAndShelterProvided && atCurrentEmployeePrice)

def section10EmployerAssociationRights (employer : Bool) : Bool :=
  employer

def section11ExclusiveMandatePermitted
    (schoolServiceCentreOrBoard eligibleAssociation mandateForSections52Through93 : Bool) : Bool :=
  schoolServiceCentreOrBoard && eligibleAssociation && mandateForSections52Through93

def section11MandateRevocationPermitted (inSection22CertificationWindow : Bool) : Bool :=
  inSection22CertificationWindow

def section11MandataryAloneOwesSection53And56Duties (qualifyingMandateInForce : Bool) : Bool :=
  qualifyingMandateInForce

def section11TribunalMayDetermineValidity (mandateUnderSection11 : Bool) : Bool :=
  mandateUnderSection11

def section12EmployerInterferenceProhibited
    (employerOrAgentOfEmployerOrEmployersAssociation seeksToDominateHinderFinanceOrParticipate :
      Bool) : Bool :=
  employerOrAgentOfEmployerOrEmployersAssociation && seeksToDominateHinderFinanceOrParticipate

def section12EmployeeAssociationInterferenceProhibited
    (employeeAssociationOrAgent belongsToEmployersAssociation
      seeksToDominateHinderFinanceOrParticipate : Bool) : Bool :=
  employeeAssociationOrAgent &&
    (belongsToEmployersAssociation || seeksToDominateHinderFinanceOrParticipate)

def section13IntimidationProhibited
    (intimidationOrThreat intendedToInduceJoiningAbstainingOrLeavingAssociation : Bool) : Bool :=
  intimidationOrThreat && intendedToInduceJoiningAbstainingOrLeavingAssociation

def section13_1IntimidationProhibited
    (intimidationOrThreat againstEmployeeOrApplicableMember
      spokeDuringRepresentingCertifiedAssociationsMeetingOrVote : Bool) : Bool :=
  intimidationOrThreat && againstEmployeeOrApplicableMember &&
    spokeDuringRepresentingCertifiedAssociationsMeetingOrVote

def section14ConductProhibited
    (employerOrAgentOfEmployerOrEmployersAssociation
      refusesEmploymentBecauseOfCodeRight seeksToCompelEmployeeToAbstainOrCease : Bool) : Bool :=
  employerOrAgentOfEmployerOrEmployersAssociation &&
    (refusesEmploymentBecauseOfCodeRight || seeksToCompelEmployeeToAbstainOrCease)

def section14GoodReasonExceptionApplies
    (employerSuspendsDismissesOrTransfers employerProvedGoodAndSufficientReason : Bool) : Bool :=
  employerSuspendsDismissesOrTransfers && employerProvedGoodAndSufficientReason

def section14_0_1ComplaintTimely
    (section12Or13Complaint section14RefusalToEmployComplaint : Bool) (daysAfterDiscovery : Nat) :
    Bool :=
  (section12Or13Complaint || section14RefusalToEmployComplaint) && decide (daysAfterDiscovery ≤ 30)

def section14_0_1DissolutionPermitted (associationParticipationInSection12BreachProven : Bool) :
    Bool :=
  associationParticipationInSection12BreachProven

def section14_0_1SyndicateDissolutionPublicationComplies
    (dissolvedProfessionalSyndicate tribunalAuthenticCopyToRegistrar registrarGazetteNotice : Bool) :
    Bool :=
  !dissolvedProfessionalSyndicate || (tribunalAuthenticCopyToRegistrar && registrarGazetteNotice)

inductive CodeRightAdverseAction where
  | dismissalSuspensionOrTransfer
  | discriminationReprisalOrOtherSanction

inductive Section15Relief where
  | reinstatementAndIndemnity
  | cancellationOrCessationAndIndemnity
  deriving DecidableEq

def section15AvailableRelief (action : CodeRightAdverseAction)
    (employerOrAgent tookActionBecauseEmployeeExercisedCodeRight : Bool) : Option Section15Relief :=
  if employerOrAgent && tookActionBecauseEmployeeExercisedCodeRight then
    some (match action with
    | .dismissalSuspensionOrTransfer => .reinstatementAndIndemnity
    | .discriminationReprisalOrOtherSanction => .cancellationOrCessationAndIndemnity)
  else none

def section15ReinstatementDaysAfterService : Nat := 8

inductive Section15IndemnityEnd where
  | orderCarriedOut
  | employeeFailedToResumeAfterDueRecall
  deriving DecidableEq

def section15IndemnityEnd (failedToResumeAfterDueRecall : Bool) : Section15IndemnityEnd :=
  if failedToResumeAfterDueRecall then .employeeFailedToResumeAfterDueRecall else .orderCarriedOut

def section15NetReinstatementIndemnity (lostSalaryAndBenefits outsideSalaryDuringPeriod : Nat) :
    Nat :=
  lostSalaryAndBenefits - outsideSalaryDuringPeriod

def section16ComplaintTimely (daysAfterSanctionOrAction : Nat) : Bool :=
  decide (daysAfterSanctionOrAction ≤ 30)

def section17RebuttablePresumptionAndEmployerBurden
    (tribunalSatisfiedEmployeeExercisedCodeRight : Bool) : Bool :=
  tribunalSatisfiedEmployeeExercisedCodeRight

def section19TribunalMayFixAmountAndOrderInterestFromComplaint
    (applicationByEmployerOrEmployee : Bool) : Bool :=
  applicationByEmployerOrEmployee

/-- Both input rates use the same unit. Additional compensation uses any positive excess. -/
def section19AdditionalAnnualRate (taxAdministrationRate legalRate : Nat) : Nat :=
  taxAdministrationRate - legalRate

def section20_0_1EmployerNoticeComplies
    (coveredConversionToNonEmployeeContractor writtenNoticeToAssociation describesChanges : Bool) :
    Bool :=
  !coveredConversionToNonEmployeeContractor || (writtenNoticeToAssociation && describesChanges)

def section20_0_1TribunalApplicationAvailable
    (associationDisagreesOnStatusConsequences : Bool) (daysAfterNoticeReceived : Nat) : Bool :=
  associationDisagreesOnStatusConsequences && decide (daysAfterNoticeReceived ≤ 30)

def section20_0_1ApplicationCopyDueWithoutDelay (applicationFiled : Bool) : Bool :=
  applicationFiled

def section20_0_1ImplementationTimingComplies
    (coveredConversion requestPeriodExpired timelyTribunalRequest
      statusAgreementReached tribunalDecisionRendered : Bool) : Bool :=
  !coveredConversion ||
    (if timelyTribunalRequest then statusAgreementReached || tribunalDecisionRendered
     else requestPeriodExpired)

def section20_0_1TribunalDecisionTimely (daysAfterApplicationReceived : Nat) : Bool :=
  decide (daysAfterApplicationReceived ≤ 60)

def section20_1ElectionComplies
    (secretBallot otherApplicableConstitutionAndBylawRulesMet intervalMet : Bool) : Bool :=
  secretBallot && otherApplicableConstitutionAndBylawRulesMet && intervalMet

def section20_1FallbackElectionIntervalComplies (specifiedIntervalYears : Option Nat)
    (yearsSinceElection : Nat) : Bool :=
  decide (yearsSinceElection ≤ specifiedIntervalYears.getD 1)

def certifiedAssociationVoterMajority (votesFor eligibleMembersVoting : Nat) : Bool :=
  decide (votesFor ≤ eligibleMembersVoting ∧ eligibleMembersVoting < 2 * votesFor)

def section20_1_1PrincipalDuesChangeAuthorized (secretBallot : Bool)
    (votesFor eligibleMembersVoting : Nat) : Bool :=
  secretBallot && certifiedAssociationVoterMajority votesFor eligibleMembersVoting

def section20_2StrikeVoteAuthorized (secretBallot : Bool)
    (votesFor eligibleMembersVoting : Nat) : Bool :=
  secretBallot && certifiedAssociationVoterMajority votesFor eligibleMembersVoting

def section20_2NoticeComplies (necessaryMeasuresTakenInCircumstances : Bool)
    (hoursBeforeBallot : Nat) : Bool :=
  necessaryMeasuresTakenInCircumstances && decide (48 ≤ hoursBeforeBallot)

def section20_3SigningCollectiveAgreementAuthorized (secretBallot : Bool)
    (votesFor eligibleMembersVoting : Nat) : Bool :=
  secretBallot && certifiedAssociationVoterMajority votesFor eligibleMembersVoting

def section20_3_1MeetingNoticeComplies
    (statesDate time place agenda sentToEachMember : Bool) : Bool :=
  statesDate && time && place && agenda && sentToEachMember

def section20_3_2BallotPeriodComplies (hoursOpen : Nat) : Bool :=
  decide (12 ≤ hoursOpen)

structure AssociationBylawContents where
  meetingNoticeMethod : Bool
  secretBallotProcedure : Bool
  quorum : Bool
  reviewTerms : Bool
  applicableQuebecAffiliationNameAndStructure : Bool
  applicableBodiesNamesCompositionAndRoles : Bool
  applicableOfficersCountMandatesAndDurations : Bool
  applicableProcedureToInformEmployeesOfOfficersNames : Bool

def section20_3_3BylawContentsComply (contents : AssociationBylawContents) : Bool :=
  contents.meetingNoticeMethod && contents.secretBallotProcedure && contents.quorum &&
    contents.reviewTerms && contents.applicableQuebecAffiliationNameAndStructure &&
    contents.applicableBodiesNamesCompositionAndRoles &&
    contents.applicableOfficersCountMandatesAndDurations &&
    contents.applicableProcedureToInformEmployeesOfOfficersNames

def section20_3_4BylawApprovalComplies
    (amendmentOnlyToMeetSection20_3_3Paragraph2OrCorrectListedErrors presentedAtMeeting : Bool)
    (votesFor eligibleMembersVoting : Nat) : Bool :=
  amendmentOnlyToMeetSection20_3_3Paragraph2OrCorrectListedErrors ||
    (presentedAtMeeting && certifiedAssociationVoterMajority votesFor eligibleMembersVoting)

def section20_3_4ReviewIntervalComplies (specifiedIntervalYears yearsSinceReview : Nat) : Bool :=
  decide (specifiedIntervalYears ≤ 5 ∧ yearsSinceReview ≤ specifiedIntervalYears)

def section20_4ChapterIXExclusive (failedToComplyWithSection20_1_1Through20_3_4 : Bool) : Bool :=
  failedToComplyWithSection20_1_1Through20_3_4

def section20_5StricterRequirementsPermitted
    (certifiedAssociation higherRequirementWithinSection20_1Through20_3_4 : Bool) : Bool :=
  certifiedAssociation && higherRequirementWithinSection20_1Through20_3_4

inductive CertificationRoute where
  | membership (members employeesInUnit : Nat)
  | absoluteMajorityBallotUnder28b32Or37 (votesFor eligibleVoters : Nat)
  | greatestNumberBallotUnder37_1 (obtainedGreatestNumber : Bool)

def section21CertificationEntitlement
    (associationOfEmployees qualifyingUnit : Bool) (route : CertificationRoute) : Bool :=
  associationOfEmployees && qualifyingUnit &&
    match route with
    | .membership members employees => certifiedAssociationVoterMajority members employees
    | .absoluteMajorityBallotUnder28b32Or37 votesFor eligibleVoters =>
        certifiedAssociationVoterMajority votesFor eligibleVoters
    | .greatestNumberBallotUnder37_1 obtainedGreatestNumber => obtainedGreatestNumber

def section21UnitMayBeSingleEmployee : Bool := true

inductive CertificationWindow where
  | unrepresented (alreadyCoveredByPendingApplicationInWholeOrPart : Bool)
  | afterCertification (monthsElapsed : Nat) (section22b_2Governs : Bool)
  | afterSection28d_1Decision (monthsElapsed : Nat)
  | afterAgreementOrSubstituteAwardExpiration (monthsElapsed : Nat)
  | shortAgreementOrSubstituteAwardExpiry (daysBefore : Nat)
  | longAgreementExpiry (daysBefore : Nat)
  | longAgreementAnniversary (anniversary daysBefore : Nat)
      (termAllows windowEndsMoreThanTwelveMonthsBeforeExpiryWindowOpens : Bool)

def section22CertificationWindowOpen
    (window : CertificationWindow)
    (noAgreement disputeNotSubmittedForArbitration disputeNotSubjectToLawfulStrikeOrLockout :
      Bool) : Bool :=
  let qualified := noAgreement &&
    (disputeNotSubmittedForArbitration || disputeNotSubjectToLawfulStrikeOrLockout)
  match window with
  | .unrepresented pending => !pending
  | .afterCertification monthsElapsed governedByB2 =>
      qualified && !governedByB2 && decide (12 ≤ monthsElapsed)
  | .afterSection28d_1Decision monthsElapsed => qualified && decide (12 ≤ monthsElapsed)
  | .afterAgreementOrSubstituteAwardExpiration monthsElapsed =>
      qualified && decide (9 ≤ monthsElapsed)
  | .shortAgreementOrSubstituteAwardExpiry daysBefore => decide (60 ≤ daysBefore ∧ daysBefore ≤ 90)
  | .longAgreementExpiry daysBefore => decide (150 ≤ daysBefore ∧ daysBefore ≤ 180)
  | .longAgreementAnniversary anniversary daysBefore termAllows moreThanTwelveMonths =>
      termAllows && moreThanTwelveMonths &&
        decide (6 ≤ anniversary ∧ anniversary % 2 = 0 ∧ 150 ≤ daysBefore ∧ daysBefore ≤ 180)

end QuebecLaw.LabourCode
