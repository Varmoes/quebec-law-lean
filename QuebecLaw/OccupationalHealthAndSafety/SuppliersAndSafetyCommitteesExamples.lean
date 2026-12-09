import QuebecLaw.OccupationalHealthAndSafety.SuppliersAndSafetyCommittees

namespace QuebecLaw.OccupationalHealthAndSafety

example : section63SupplyCompliant .install true true false = false := rfl
example : section64PriorNoticeRequired .supply true false true true false = false := rfl
example : section64PriorNoticeRequired .supply true false false true false = true := rfl
example : section64NoticeCompliant true false = false := rfl
example : section65InspectorMayObtainExpertOpinion true true = true := rfl
example : section65ClaimedExpertCostPayable .user true = true := rfl
example : section66CommissionMayProhibitOrRestrict .activityPotentiallyEmittingContaminant true =
    true := rfl
example : section67DangerousSubstanceLabelCompliant false false true = true := rfl
example : section68CountedWorkers 19 1 = 20 := rfl
example : section68EstablishmentCommitteeRequired 20 false = false := rfl
example : section68EstablishmentCommitteeRequired 21 false = true := rfl
example : section68EstablishmentCommitteeRequired 0 true = true := rfl
example : section68MustMaintainAfterDrop true false = false := rfl
example : section68_1SharedCommitteeReplacesLocalCommittees true = true := rfl
example : section68_1AdaptedSingleCommitteeRulesApply true = true := rfl
example : section68_1LocalCommitteesMustBeEstablishedWithoutDelay true true = true := rfl
example : section68_2AdditionalCommitteeAvailable true false true = true := rfl
example : section68_2AdaptedChapterAndPreventionResponsibilitiesApply true = true := rfl
example : section69VoluntaryCommitteeAvailableOutside68And68_1 true = false := rfl
example : section69VoluntaryCommitteeMakesOwnRulesInsteadOfChapter true = true := rfl
example : section70WorkerRepresentativeCount (some 4) 3 = 4 := rfl
example : section70EmployerCountCompliant 5 4 = false := rfl
example : section71CompositionCompliant 3 6 true true = true := rfl
example : section72DesignationRoute 2 true false = .designationUnderApplicableRegulation := rfl
example : section72DesignationCompliant .designationUnderApplicableRegulation
    .designationUnderApplicableRegulation false = false := rfl
example : section73VotesPerSide = 1 := rfl
example : section74MeetingMaximumIntervalInMonths none (some 2) = 2 := rfl
example : section74OperationRulesCompliant false true false = false := rfl
example : section74_1MeetingTimeCompliant false true = true := rfl
example : section75ExpertParticipationPermitted true false = false := rfl
example : section76RepresentativeDeemedAtWork true true = true := rfl
example : section77RepresentativeMustNotify true true = true := rfl
example : section77NotificationRecipientQualifies .employersAgent = true := rfl
example : Section78CommitteeFunction.identifyAndAnalyzeRisksIncludingForWorkers16OrUnderAndIdentifyContaminants
    ∈ section78CommitteeFunctions := by decide
example : section78MayConsultOccupationalHealthProvider true = true := rfl
example : section78_1TrainingCompliant true false = false := rfl
example : section78_1PaidReleaseAvailable true = true := rfl
example : section78_1CommissionBearsExpense .accommodation true = true := rfl
example : section79WrittenDisagreementProcessCompliant true true false = false := rfl
example : section79EitherPartyMayRefer true = true := rfl
example : section79CommissionDecisionExecutory true = true := rfl
example : section80PostingCompliant false = false := rfl
example : section81ActionProhibited .dismissSuspendTransferOrOtherPenalty true true = false := rfl
example : section81ActionProhibited .discriminationOrReprisal true true = true := rfl
example : section82MultipleCommitteesAvailable true true false = false := rfl
example : section82EquivalentRightsAndFunctions true = true := rfl
example : section82WorkerDesignationCompliant .bySingleCertifiedAssociation true = true := rfl
example : section83WholeEstablishmentCommitteeCompliant true false = false := rfl
example : section83PreventionProgramCompliant true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
