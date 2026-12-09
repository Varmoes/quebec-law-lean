import QuebecLaw.Property.CoownershipGovernance

namespace QuebecLaw.Property

example : injuredCoownerOrSyndicateMaySeekInjunction true true true = true := rfl
example : courtMayOrderCoownershipFractionSale true false = false := rfl
example : syndicateMayBringDefectAction .latentDefect true false = false := rfl
example : latentDefectDiligenceRunsFromNewBoardElection true true false = false := rfl
example : syndicateMayAcquireImmovableRightsInPreference true true true = true := rfl
example : syndicateMayAcquireUnnotifiedTransferredRights true true true true false = false := rfl
example : syndicateMayJoinCoownershipAssociation true true = true := rfl
example : architectOrEngineerMustProvideImmovablePlansAndSpecifications true true = true := rfl
example : courtMayAppointOrReplaceSyndicateDirectorAndSetTerms true false true = true := rfl
example : coownershipRemoteParticipationPermitted false = false := rfl
example : coownershipRemoteVotePermitted true true true false = false := rfl
example : syndicateManagerHasSimpleAdministration = true := rfl
example : coownershipArrearsDisqualifyDirectorAndDepriveVote true true = false := rfl
example : boardTransmissionToCoownersMeetsDeadline true 30 = true := by decide
example : boardDecisionReviewAvailable .annul true false true false false 91 = false := by decide
example : boardDecisionReviewAvailable .amend true true false false false 90 = false := by decide
example : courtMayOrderReliefForBlockedSyndicateBoard true true = true := rfl
example : courtMayReplaceSyndicateBoardWithProvisionalAdministrator false = false := rfl
example : CoownershipAnnualMeetingNotice.hasRequiredAttachments
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : coownerMayAddAgendaQuestion 5 = true := by decide
example : coownershipHasVotingMajority 10 20 = false := by decide
example : reconvenedCoownershipMeetingHasQuorum true 3 4 = true := by decide
example : reconvenedMeetingMayConsiderArticle1097Matter true 5 10 = false := by decide
example : coownershipVotesAreProportional 8 12 2 3 = true := by decide
example : absentIndivisaryPresumedToMandateOtherIndivisaries true true false = false := rfl
example : smallCoownershipMeetingVotes 4 10 12 2 = 2 := rfl
example : developerVotesWithinCoownershipCap 5 100 26 .afterThirdAnniversary = false := by decide
example : personIsCoownershipDeveloper false true true true true = false := rfl
example : votingRightsAssignmentOpposableToSyndicate false = false := rfl
example : coownershipHasVotingMajority 4 7 = true := by decide
example : qualifiedCoownershipDecisionHasRequiredVotes .constructionForNewFractions 6 8 = true :=
  by decide

end QuebecLaw.Property
