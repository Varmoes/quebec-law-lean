import QuebecLaw.Police.EthicsInvestigationsAndReview

namespace QuebecLaw.Police.EthicsInvestigationsAndReview

example : section169ComplaintDecisionNoticeComplies ⟨true, true, true, false, true, true⟩ =
    false := rfl
example : section169ReportDecisionNoticeComplies true true false false = true := rfl
example : section169ReviewRequestTimely true 15 = true := rfl
example : section169ReviewRequestTimely true 16 = false := rfl
example : section169ReviewDecisionTimely 11 = false := rfl
example : section170InvestigationRequired true false true = true := rfl
example : section170InvestigationDiscretionAvailable false true = true := rfl
example : section170InvestigationNoticeComplies true true true true false = false := rfl
example : section171DesignationTimely .ministersRequest 15 = true := rfl
example : section171DesignationTimely .conciliationRefusedOrFailedOnDiscriminationComplaint 16 =
    false := rfl
example : section171InvestigatorAssignmentPermitted true = false := rfl
example : section172CostsComply true false = false := rfl
example : section173InvestigatorCredentialsComply true true false = false := rfl
example : section174StationEntryAndExaminationPermitted true false true true = false := rfl
example : section176ReportWithinPermittedPeriod false true = true := rfl
example : section176DelayNoticeComplies true false = false := rfl
example : section177ExtraProvincialSupplementaryInvestigationMayBeRequested true false = false :=
  rfl
example : section178DispositionAvailable true (.citeBeforePoliceEthicsTribunal false) = false :=
  rfl
example : section178CommissionerMayReviseForCause true (.dismissComplaint true) = true := rfl
example : section178CommissionerMayReviseForCause true .referToDirectorOfCriminalAndPenalProsecutions =
    false := rfl
example : section179PostInvestigationNoticeComplies true true true true false = false := rfl
example : section180WrittenNoticeComplies true false = false := rfl
example : section181TribunalReviewTimely true true 30 = true := rfl
example : section181TribunalReviewTimely true true 31 = false := rfl
example : section182ReviewApplicationComplies true true false = false := rfl
example : section183AdaptedReviewProvisions.length = 6 := rfl
example : section184ReviewRecordComplies false = false := rfl
example : section185ReviewRemedyPermitted true true (.orderCitation true) = true := rfl
example : section185ReviewRemedyPermitted true false .orderNewInvestigation = false := rfl
example : section186SameFactsCitationIneligibleForPriorReviewer true true = true := rfl
example : section187ObservationsPermitted false true true = true := rfl
example : section187ObservationsHandlingComplies true true = false := rfl
example : section188RecommendationAvailable .acknowledgeAppropriateConduct true = true := rfl
example : section189InformationOrDocumentDemandPermitted true true true = false := rfl
example : section190InterferenceProhibited true true .refusalToPermitCopy = false := rfl
example : section191InquiryPowersAndImmunityApply true true = false := rfl
example : section191PowerToImposeImprisonment = false := rfl
example : section192Sections189Through191Excluded true = true := rfl
example : section192StatementUseBarred true true true = false := rfl
example : section193JudicialReviewOrProvisionalRemedyBarApplies true true = false := rfl

end QuebecLaw.Police.EthicsInvestigationsAndReview
