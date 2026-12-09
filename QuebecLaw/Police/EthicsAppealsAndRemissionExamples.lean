import QuebecLaw.Police.EthicsAppealsAndRemission

namespace QuebecLaw.Police

example : ethicsLeaveJudgmentStandsForInscription true = true := rfl
example : ethicsAppealSuspendsDecision true true = false := rfl
example : ethicsAppealHasPriority = true := rfl
example : ethicsAppealMayAdmitNewEvidence true false = false := rfl
example : ethicsAppealProtectiveOrderAvailable true = true := rfl
example : ethicsAppealAdaptedReferences.contains (233, some 2) = true := by decide
example : ethicsAppealAuthorizedDispositions.length = 2 := rfl
example : ethicsAppealDecisionFinalAndWithoutAppeal = true := rfl
example : ethicsAppealDecisionRevisionOrRevocationAvailable true false = false := rfl
example : ethicsChapterCourtRegulationAvailable true true = true := rfl
example : ethicsRemissionAdmissible ⟨true, false, true, true, false, false, true, false, false⟩ =
    false := rfl
example : ethicsRemissionWaitingYearsForEvent .reprimandEnforced = 2 := rfl
example : ethicsRemissionWaitingYearsForEvent .newPenaltyEnforcedAfterRemission = 3 := rfl
example : simultaneousPoliceEthicsPenaltiesWaitingYears .suspensionOrDemotionEnforced = 3 := rfl
example : ethicsRemissionRequiredIdentificationComplete true true true false = false := rfl
example : ethicsRemissionCommissionerResponseDays = 15 := rfl
example : ethicsRemissionCurrentDirectorResponseDays = 30 := rfl
example : ethicsRemissionInitialDisposition true true true false false false false =
    .grantOfRight := rfl
example : ethicsRemissionInitialDisposition true true true false true false false =
    .tribunalAssessment := rfl
example : ethicsRemissionInitialDisposition false false false true false false false =
    .reasonedInadmissibilityNotice := rfl
example : ethicsRemissionMustGatherObservations false true = true := rfl
example : ethicsRemissionHearingUsesSubdivision2 = false := rfl
example : ethicsRemissionCertificateRequired false true = true := rfl
example : remittedEthicsTransgressionMayBeInvoked false true = true := rfl
example : deniedEthicsRemissionReviewAvailable true false = false := rfl
example : grantedEthicsRemissionReviewAvailable true true = true := rfl

end QuebecLaw.Police
