namespace QuebecLaw.Cooperatives.MembershipAndGeneralMeetings

/-- C-67.2, s. 53. By-law mandate for members to undertake transactions through the cooperative. -/
def memberTransactionUndertakingRequired (byLawRequires applicableByLawConditions : Prop) : Prop :=
  byLawRequires ∧ applicableByLawConditions

/-- C-67.2, s. 54. By-law power to require contributions for operating expenses. -/
def memberOperatingContributionAuthorized (byLawImposes coversOperatingExpenses : Prop) : Prop :=
  byLawImposes ∧ coversOperatingExpenses

/-- C-67.2, s. 54.1. One-year deadline and mediation by-law contents. -/
def mediationByLawDutyMet (adoptedWithinFollowingYear determinesMediationConditions coversMemberAndAuxiliaryDisputes : Prop) : Prop :=
  adoptedWithinFollowingYear ∧ determinesMediationConditions ∧ coversMemberAndAuxiliaryDisputes

/-- C-67.2, s. 55. Written notice and ordinary or expedited resignation timeline. -/
def resignationNoticeEffective (writtenToBoard thirtyDaysElapsed boardAcceptsEarly : Prop) : Prop :=
  writtenToBoard ∧ (thirtyDaysElapsed ∨ boardAcceptsEarly)

/-- C-67.2, s. 56. Board consent required for resignation during a qualifying contract. -/
def contractMemberMayResign (coveredContractInTerm boardConsents : Prop) : Prop :=
  ¬ coveredContractInTerm ∨ boardConsents

/-- C-67.2, s. 57. Statutory grounds and limits on expelling a current director. -/
def membershipExpulsionGrounds (statutoryGround currentDirector dismissedAsDirector : Prop) : Prop :=
  statutoryGround ∧ (¬ currentDirector ∨ dismissedAsDirector)

/-- C-67.2, s. 57.1. By-law authority and the four eligible grounds for a substitute penalty. -/
def alternativePenaltyWithinScope (byLawAuthorizes breachByLaws unmetEngagement insufficientBusiness competition : Prop) : Prop :=
  byLawAuthorizes ∧ (breachByLaws ∨ unmetEngagement ∨ insufficientBusiness ∨ competition)

/-- C-67.2, s. 58. Two-thirds of votes cast by directors present. -/
def memberDisciplineVoteSufficient (votesFor votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesFor ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesFor

/-- C-67.2, s. 59. Maximum duration of six months. -/
def memberSuspensionWithinMaximum (months : Nat) : Prop :=
  months ≤ 6

/-- C-67.2, s. 60. Permanent right loss on exit and temporary loss on suspension absent contrary decision. -/
def memberRightsLost (resignedOrExpelled suspended boardPreservesRights : Prop) : Prop :=
  resignedOrExpelled ∨ (suspended ∧ ¬ boardPreservesRights)

/-- C-67.2, s. 60.1. Three grounds under an authorized by-law. -/
def meetingVoteSuspensionGrounds (byLawAuthorizes noBusiness deficientBusiness coveredWorkerWithInsufficientWork : Prop) : Prop :=
  byLawAuthorizes ∧ (noBusiness ∨ deficientBusiness ∨ coveredWorkerWithInsufficientWork)

/-- C-67.2, s. 60.2. Written contest within fifteen days of receipt. -/
def votingSuspensionChallengeTimely (daysAfterReceipt : Nat) (written : Prop) : Prop :=
  written ∧ daysAfterReceipt ≤ 15

/-- C-67.2, s. 61. Fewer than 25 members, 90 percent approval and annual written agreement. -/
def directorlessYearAgreementComplies (members approvals : Nat) (writtenAnnualAgreement : Prop) : Prop :=
  0 < members ∧ members < 25 ∧ approvals ≤ members ∧ 9 * members ≤ 10 * approvals ∧ writtenAnnualAgreement

/-- C-67.2, s. 62. Three required officers when members administer directly. -/
def directAdministrationOfficersDesignated (directorlessAgreement chosePresidentFromMembers choseVicePresidentFromMembers choseSecretaryFromMembers : Prop) : Prop :=
  directorlessAgreement ∧ chosePresidentFromMembers ∧ choseVicePresidentFromMembers ∧ choseSecretaryFromMembers

/-- C-67.2, s. 62.1. Range of rules adapted for member administration meetings. -/
def adaptedBoardMeetingRulesApply (sectionNumber : Nat) : Prop :=
  92 ≤ sectionNumber ∧ sectionNumber ≤ 98

/-- C-67.2, s. 62.2. Limited annual meeting notice to a federation for a directorless cooperative. -/
def directorlessNoticeReliefApplies (agreedNoDirectors annualMeeting federationMember : Prop) : Prop :=
  agreedNoDirectors ∧ annualMeeting ∧ federationMember

/-- C-67.2, s. 63. The members constitute the general meeting in either meeting class. -/
def generalMeetingConstituted (membersConvened annualOrSpecialMeeting : Prop) : Prop :=
  membersConvened ∧ annualOrSpecialMeeting

/-- C-67.2, s. 64. Ordinary or reconvened meeting retaining original agenda. -/
def generalMeetingMayProceed (applicableQuorumMet validSecondCall sameAgenda : Prop) : Prop :=
  applicableQuorumMet ∨ (validSecondCall ∧ sameAgenda)

/-- C-67.2, s. 65. Manner, timing and content for member and applicable federation notice. -/
def ordinaryMeetingNoticeComplies (prescribedManner placeDateTimeAndMatters prescribedTiming federationNoticeWhenMember : Prop) : Prop :=
  prescribedManner ∧ placeDateTimeAndMatters ∧ prescribedTiming ∧ federationNoticeWhenMember

/-- C-67.2, s. 66. Express waiver or attendance absent sole objection. -/
def memberNoticeWaived (expressWaiver attends solelyObjectsToIrregularCall : Prop) : Prop :=
  expressWaiver ∨ (attends ∧ ¬ solelyObjectsToIrregularCall)

/-- C-67.2, s. 67. Written unanimous resolution has general meeting validity. -/
def writtenResolutionValid (written allMembersSigned : Prop) : Prop :=
  written ∧ allMembersSigned

/-- C-67.2, s. 68. One vote at most whatever shareholdings. -/
def memberWithinVoteLimit (votes : Nat) : Prop :=
  votes ≤ 1

/-- C-67.2, s. 69. Absent individual member may authorize a nonmember adult subject to by-laws. -/
def individualProxyAllowed (byLawsPermitOrDefault absentIndividualMember authorizesAdult whoIsNotMember : Prop) : Prop :=
  byLawsPermitOrDefault ∧ absentIndividualMember ∧ authorizesAdult ∧ whoIsNotMember

/-- C-67.2, s. 70. Entity member representation and multiple-representation limit. -/
def entityProxyComplies (legalPersonOrPartnershipMember representsNoOtherMember : Prop) : Prop :=
  legalPersonOrPartnershipMember ∧ representsNoOtherMember

/-- C-67.2, s. 72. Majority and casting vote. -/
def generalDecisionCarried (votesFor votesAgainst : Nat) (favorableEligibleCastingVote : Prop) : Prop :=
  votesAgainst < votesFor ∨ (votesFor = votesAgainst ∧ favorableEligibleCastingVote)

/-- C-67.2, s. 73. Qualifying membership numbers or geography and prescribed by-law contents. -/
def groupRepresentationByLawGrounds (members : Nat) (multipleJudicialDistricts containsRequiredRules : Prop) : Prop :=
  (100 < members ∨ multipleJudicialDistricts) ∧ containsRequiredRules

/-- C-67.2, s. 74. Default one vote or by-law count tied to represented members. -/
def representativeVotingAllowance (representedMembers : Nat) (proportionalByLaw : Bool) : Nat :=
  if proportionalByLaw then representedMembers else 1

/-- C-67.2, s. 75. Represented members may attend unless by-law provides otherwise. -/
def representedMemberMayAttend (byLawPrescribesOtherwise : Prop) : Prop :=
  ¬ byLawPrescribesOtherwise

/-- C-67.2, s. 76. Six-month limit on annual meetings. -/
def annualMeetingTimely (withinSixMonthsOfFiscalYearEnd : Prop) : Prop :=
  withinSixMonthsOfFiscalYearEnd

/-- C-67.2, s. 76.1. By-law may prescribe one of two annual-report access routes. -/
def annualReportAvailabilityByLawComplies (copyWithNotice madeAvailableAtLocationIdentifiedInNotice : Prop) : Prop :=
  copyWithNotice ∨ madeAvailableAtLocationIdentifiedInNotice

/-- C-67.2, s. 76.2. Remote annual meeting with direct communication, subject to by-laws. -/
def remoteAnnualMeetingAllowed (byLawsPermitOrDefault allParticipantsCanCommunicateDirectly : Prop) : Prop :=
  byLawsPermitOrDefault ∧ allParticipantsCanCommunicateDirectly

/-- C-67.2, s. 76.3. Verifiability and secrecy when requested for virtual votes. -/
def remoteVoteMethodComplies (byLawsPermitOrDefault remoteDirectCommunication laterVerifiable secretBallotRequested secrecyProtected : Prop) : Prop :=
  byLawsPermitOrDefault ∧ remoteDirectCommunication ∧ laterVerifiable ∧ (secretBallotRequested → secrecyProtected)

/-- C-67.2, s. 77. Five hundred applicants for larger cooperatives or one-quarter for smaller ones. -/
def specialMeetingRequisitionThresholdMet (members requisitioners : Nat) : Prop :=
  0 < members ∧ requisitioners ≤ members ∧
    ((2000 ≤ members ∧ 500 ≤ requisitioners) ∨ (members < 2000 ∧ members ≤ 4 * requisitioners))

/-- C-67.2, s. 78. Substitute callers after twenty-one days without a meeting. -/
def requisitionersMayCallMeeting (notHeldWithinTwentyOneDays federationRequested twoMemberRequisitionSignatories : Prop) : Prop :=
  notHeldWithinTwentyOneDays ∧ (federationRequested ∨ twoMemberRequisitionSignatories)

end QuebecLaw.Cooperatives.MembershipAndGeneralMeetings
