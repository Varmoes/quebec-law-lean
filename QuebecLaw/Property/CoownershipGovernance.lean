namespace QuebecLaw.Property

/-- Article 1080. -/
def injuredCoownerOrSyndicateMaySeekInjunction
    (applicantIsInjuredSyndicateOrCoowner ownerRefusesToComplyWithDeclaration
      refusalCausesSeriousAndIrreparableInjury : Bool) : Bool :=
  applicantIsInjuredSyndicateOrCoowner && ownerRefusesToComplyWithDeclaration &&
    refusalCausesSeriousAndIrreparableInjury

def courtMayOrderCoownershipFractionSale
    (injunctionExists ownerViolatesOrRefusesInjunction : Bool) : Bool :=
  injunctionExists && ownerViolatesOrRefusesInjunction

inductive CoownershipDefectGround where
  | latentDefect | faultyDesign | constructionDefect | groundDefect | other

/-- Article 1081. -/
def syndicateMayBringDefectAction (ground : CoownershipDefectGround)
    (defectAffectsPrivatePortions affectedOwnersAuthorized : Bool) : Bool :=
  (!defectAffectsPrivatePortions || affectedOwnersAuthorized) && match ground with
    | .other => false
    | _ => true

def latentDefectDiligenceRunsFromNewBoardElection
    (latentDefectAction defendantRaisesLackOfDiligence newBoardElectedAfterLossOfControl : Bool) :
    Bool :=
  latentDefectAction && defendantRaisesLackOfDiligence && newBoardElectedAfterLossOfControl

/-- Article 1082. The notice concerns an intended transfer by onerous title by the owner. -/
def syndicateMayAcquireImmovableRightsInPreference
    (immovableUnderEmphyteusisOrSuperficies notifiedOfIntendedOnerousTransfer
      withinSixMonthsOfNotice : Bool) : Bool :=
  immovableUnderEmphyteusisOrSuperficies && notifiedOfIntendedOnerousTransfer &&
    withinSixMonthsOfNotice

def syndicateMayAcquireUnnotifiedTransferredRights
    (immovableUnderEmphyteusisOrSuperficies intendedTransferNotNotified
      thirdPersonAcquiredRights withinSixMonthsOfLearning reimbursedPriceAndCosts : Bool) :
    Bool :=
  immovableUnderEmphyteusisOrSuperficies && intendedTransferNotNotified &&
    thirdPersonAcquiredRights && withinSixMonthsOfLearning && reimbursedPriceAndCosts

/-- Article 1083. -/
def syndicateMayJoinCoownershipAssociation
    (associationOfSyndicates commonServicesOrInterestsPurpose : Bool) : Bool :=
  associationOfSyndicates && commonServicesOrInterestsPurpose

/-- Article 1083.1. The syndicate bears the expense of obtaining these records. -/
def architectOrEngineerMustProvideImmovablePlansAndSpecifications
    (holdsThePlansAndSpecifications syndicateRequestedThem : Bool) : Bool :=
  holdsThePlansAndSpecifications && syndicateRequestedThem

/-- Article 1084. By-laws otherwise govern composition and office terms. -/
def courtMayAppointOrReplaceSyndicateDirectorAndSetTerms
    (coownerApplied bylawsSilent cannotProceedUnderBylaws : Bool) : Bool :=
  coownerApplied && (bylawsSilent || cannotProceedUnderBylaws)

def syndicateBoardCompositionAndOfficeTermsGovernedByBylaws : Bool := true

/-- Articles 1084.1 and 1088.1. -/
def coownershipRemoteParticipationPermitted
    (allParticipantsCanCommunicateDirectlyAndImmediately : Bool) : Bool :=
  allParticipantsCanCommunicateDirectlyAndImmediately

/-- Articles 1084.1 and 1089.1. Applies to directors and to co-owners at their respective meetings. -/
def coownershipRemoteVotePermitted
    (validRemoteParticipation votesVerifiableAfterwards secretVoteRequested secrecyProtected :
      Bool) : Bool :=
  validRemoteParticipation && votesVerifiableAfterwards &&
    (!secretVoteRequested || secrecyProtected)

/-- Article 1085. A manager need not be a co-owner. -/
def syndicateMayEntrustDailyAdministrationToManager : Bool := true
def syndicateManagerHasSimpleAdministration : Bool := true

/-- Articles 1086 and 1094. At exactly three months the threshold has not yet been exceeded. -/
def coownershipArrearsDisqualifyDirectorAndDepriveVote
    (shareUnpaidMoreThanThreeMonths allCommonExpensesPaid : Bool) : Bool :=
  shareUnpaidMoreThanThreeMonths && !allCommonExpensesPaid

def syndicateMayReplaceDirectorOrManagerForArrears
    (directorOrManagerIsCoowner neglectsCommonExpensePayment : Bool) : Bool :=
  directorOrManagerIsCoowner && neglectsCommonExpensePayment

/-- Article 1086.1. Days are counted from the meeting or passage of the written resolution. -/
def boardTransmissionToCoownersMeetsDeadline
    (minutesOrWrittenResolutionSentToCoowners : Bool) (elapsedDays : Nat) : Bool :=
  minutesOrWrittenResolutionSentToCoowners && decide (elapsedDays ≤ 30)

inductive SyndicateBoardDecisionRemedy where
  | annul
  | amend

/-- Article 1086.2. Amendment is exceptional. -/
def boardDecisionReviewAvailable (remedy : SyndicateBoardDecisionRemedy)
    (applicantIsCoownerOrDirector biased intentToInjure disregardForCoownersRights
      exceptionalAmendmentJustified : Bool) (daysAfterDecision : Nat) : Bool :=
  applicantIsCoownerOrDirector && (biased || intentToInjure || disregardForCoownersRights) &&
    decide (daysAfterDecision ≤ 90) && match remedy with
    | .annul => true
    | .amend => exceptionalAmendmentJustified

/-- Article 1086.3. The supplied blockage must be due to impediment or systematic opposition. -/
def courtMayOrderReliefForBlockedSyndicateBoard
    (applicantIsCoownerOrDirector qualifyingVotingBlockage : Bool) : Bool :=
  applicantIsCoownerOrDirector && qualifyingVotingBlockage

/-- Article 1086.4. The court may set terms of the provisional administration. -/
def courtMayReplaceSyndicateBoardWithProvisionalAdministrator
    (circumstancesWarrantReplacement : Bool) : Bool :=
  circumstancesWarrantReplacement

structure CoownershipAnnualMeetingNotice where
  balanceSheetAttached : Bool
  priorIncomeStatementAttached : Bool
  debtsAndClaimsStatementAttached : Bool
  budgetForecastAttached : Bool
  applicableDraftDeclarationAmendmentsAttached : Bool
  applicableContractAndWorkTermsNoteAttached : Bool

/-- Article 1087. -/
def CoownershipAnnualMeetingNotice.hasRequiredAttachments (notice : CoownershipAnnualMeetingNotice) :
    Bool :=
  notice.balanceSheetAttached && notice.priorIncomeStatementAttached &&
    notice.debtsAndClaimsStatementAttached && notice.budgetForecastAttached &&
    notice.applicableDraftDeclarationAmendmentsAttached &&
    notice.applicableContractAndWorkTermsNoteAttached

/-- Article 1088. -/
def coownerMayAddAgendaQuestion (daysFromReceivingNotice : Nat) : Bool :=
  decide (daysFromReceivingNotice ≤ 5)

def boardMustGivePriorWrittenNoticeOfNewAgendaQuestion (questionNewlyAdded : Bool) : Bool :=
  questionNewlyAdded

/-- Articles 1089 and 1096. The second input is the applicable total vote weight. -/
def coownershipHasVotingMajority (qualifyingVotes totalVotes : Nat) : Bool :=
  decide (qualifyingVotes ≤ totalVotes ∧ totalVotes < 2 * qualifyingVotes)

/-- Article 1089. Later-meeting quorum aggregates the specified members, not their vote weights. -/
def reconvenedCoownershipMeetingHasQuorum
    (noticeGivenToAllCoowners : Bool) (membersCountedTowardQuorum presentOrRepresented : Nat) :
    Bool :=
  noticeGivenToAllCoowners && decide (0 < presentOrRepresented ∧
    membersCountedTowardQuorum ≤ presentOrRepresented ∧
    3 * presentOrRepresented ≤ 4 * membersCountedTowardQuorum)

def reconvenedMeetingMayConsiderArticle1097Matter
    (quorumMet : Bool) (votesHeldAtMeeting allCoownersVotes : Nat) : Bool :=
  quorumMet && coownershipHasVotingMajority votesHeldAtMeeting allCoownersVotes

def coownershipMeetingMustAdjourn
    (noInitialQuorum quorumLaterLost coownerRequestsAdjournment : Bool) : Bool :=
  noInitialQuorum || (quorumLaterLost && coownerRequestsAdjournment)

/-- Article 1090. Ratios are specified by cross-multiplication to retain exact fractional shares. -/
def coownershipVotesAreProportional
    (allocatedVotes totalVotePool relativeWeight totalWeight : Nat) : Bool :=
  decide (0 < totalWeight ∧ relativeWeight ≤ totalWeight ∧
    allocatedVotes * totalWeight = totalVotePool * relativeWeight)

def absentIndivisaryPresumedToMandateOtherIndivisaries
    (absent thirdPersonMandatedInWriting representationRefused : Bool) : Bool :=
  absent && !thirdPersonMandatedInWriting && !representationRefused

/-- Article 1091. -/
def smallCoownershipMeetingVotes
    (fractionCount ownersVotes allVotes otherOwnersPresentOrRepresentedVotes : Nat) : Nat :=
  if fractionCount < 5 && coownershipHasVotingMajority ownersVotes allVotes then
    otherOwnersPresentOrRepresentedVotes
  else ownersVotes

inductive DeveloperVotingPeriod where
  | beforeSecondAnniversary
  | secondThroughThirdAnniversary
  | afterThirdAnniversary

/-- Article 1092. The test preserves exact percentages and treats occupied-fraction votes separately. -/
def developerVotesWithinCoownershipCap
    (fractionCount totalVotes votesBeyondOccupiedFraction : Nat) (period : DeveloperVotingPeriod) :
    Bool :=
  if fractionCount < 5 then true else match period with
    | .beforeSecondAnniversary => true
    | .secondThroughThirdAnniversary => decide (100 * votesBeyondOccupiedFraction ≤ 60 * totalVotes)
    | .afterThirdAnniversary => decide (100 * votesBeyondOccupiedFraction ≤ 25 * totalVotes)

/-- Article 1093. The exception concerns a good-faith, market-price acquirer intending occupancy. -/
def personIsCoownershipDeveloper
    (ownedAtLeastHalfAtRegistration successorOfSuchOwner goodFaithFractionPurchase
      marketValuePrice intendedOccupancy : Bool) : Bool :=
  (ownedAtLeastHalfAtRegistration || successorOfSuchOwner) &&
    !(goodFaithFractionPurchase && marketValuePrice && intendedOccupancy)

/-- Article 1095. -/
def votingRightsAssignmentOpposableToSyndicate (declaredToSyndicate : Bool) : Bool :=
  declaredToSyndicate

/-- Article 1097. Includes cost apportionment and movable hypothec in the common-work category. -/
inductive QualifiedCoownershipDecision where
  | immovableAcquisitionOrAlienation
  | alterationEnlargementOrImprovementOfCommonPortions
  | apportionmentOfCommonWorkCost
  | movableHypothecForCommonWork
  | constructionForNewFractions
  | amendmentOfConstitutiveActOrFractionDescriptions
  | amendmentOfPrivatePortionDescriptionUnderArticle1070

def qualifiedCoownershipDecisionHasRequiredVotes
    (_matter : QualifiedCoownershipDecision) (votesFor presentOrRepresentedVotes : Nat) : Bool :=
  decide (0 < presentOrRepresentedVotes ∧ votesFor ≤ presentOrRepresentedVotes ∧
    3 * presentOrRepresentedVotes ≤ 4 * votesFor)

end QuebecLaw.Property
