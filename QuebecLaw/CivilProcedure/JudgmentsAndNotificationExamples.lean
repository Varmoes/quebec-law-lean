import QuebecLaw.CivilProcedure.JudgmentsAndNotification

namespace QuebecLaw.CivilProcedure

example : article321DecidingJudgmentFormMet true false = false := rfl
example : article322MaySeekReview true (.nonContentious true) = false := rfl
example : article323PartiesMustHaveOpportunityToAddressUndebatedRule true true = true := rfl
example : article324JudgmentDeadline .defaultOfDefendant = ⟨1, .caseReadyForJudgment⟩ := rfl
example : article324JudgmentDeadline .qualifyingPretrialExaminationObjection =
    ⟨1, .courtSeizedOfObjection⟩ := rfl
example : article325IncludeInClerksReport 2 1 44 = false := rfl
example : article325IncludeInClerksReport 2 1 45 = true := rfl
example : article326NewlyAppointedJudgeMustContinuePendingCases true false = false := rfl
example : article327MinisterBearsCosts true false = true := rfl
example : ExecutableCivilJudgmentFacts.article328RequirementsMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : article329BodilyInjuryReservationRequirementsMet true false = false := rfl
example : article330AuthorizationPeriodMonths (.ordinary none) = 6 := rfl
example : article330AuthorizationPeriodMonths (.careBodyPartAlienationOrInstitutionalConfinement none) =
    3 := rfl
example : NonContentiousSaleJudgmentFacts.article331RequirementsMet ⟨true, true, true, false⟩ =
    false := rfl
example : article332ExpertLiquidationAndSupportingDocumentsRequired true true = true := rfl
example : article333PriorProceduralStateRestored true true false = false := rfl
example : article334TranscriptRequirementsMet true true false = false := rfl
example : article335EntryNoticeRequired true true = false := rfl
example : article336NotifyPublicCuratorWithoutDelay (.designationOfSuppletiveTutor 4000000) =
    false := rfl
example : article336NotifyPublicCuratorWithoutDelay (.designationOfSuppletiveTutor 4000001) =
    true := rfl
example : article336ParentalAuthorityCertificate false false true true = .maySendOnRequest := rfl
example : article337SubstituteMaySignTranscript true true true = true := rfl

end QuebecLaw.CivilProcedure
