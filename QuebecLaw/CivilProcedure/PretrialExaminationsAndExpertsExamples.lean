import QuebecLaw.CivilProcedure.PretrialExaminationsAndExperts

namespace QuebecLaw.CivilProcedure

example : article220SettlementProcedureCompliant true false false = false := rfl
example : article221ExamineeEligible .party true true false = false := rfl
example : article221ExamineeEligible .other false true false = true := rfl
example : article221ScopeAndProtocolCompliant .documentaryDisclosure true false = false := rfl
example : article221MayDecideDisclosureUndertakingOnRecord true = true := rfl
example : article222MayCallAffiant true = true := rfl
example : article222QuestionPermitted true = true := rfl
example : article222AffidavitRejected true false = true := rfl
example : article223WrittenExaminationCompliant true true false true false true true = false := rfl
example : article223SilenceMayBeAdmission false true = false := rfl
example : article223ObjectionMayBeDecidedOnRecord true = true := rfl
example : article223FilingCompliant true = true := rfl
example : article224AnswersCompliant true true true false = false := rfl
example : article224OrganizationalAnswersAuthorized false true = true := rfl
example : article225FactsHeldProvedAgainstExaminee .additionalNecessaryAndRelevantCourtQuestion true false =
    true := rfl
example : article225CourtMayRelieveDefault true = true := rfl
example : article226OralExaminationNoticeCompliant 4 true = false := rfl
example : article226ProcedureWithoutAgreementCompliant false true 5 true = true := rfl
example : article226MeasuresAgainstConfrontationRequired true false = true := rfl
example : article227DepositionCompliant true false true = true := rfl
example : Article227ExaminingPartyProduction.noProduction ∈ article227ProductionChoices := by decide
example : article227AnotherPartyMaySeekProduction true = true := rfl
example : article228AnticipatedObjectionMayBeSubmitted true = true := rfl
example : article228MayRefrainFromAnswering .presumedIrrelevanceInSexualOrSpousalViolenceMatter =
    true := rfl
example : article228ProtectedObjectionTimely .fundamentalRights 6 = false := rfl
example : article228OrdinaryObjectionProcedureCompliant .ordinaryRelevanceOrOther true false true =
    true := rfl
example : article228ObjectionMayBeDecidedOnRecord = true := rfl
example : article229PretrialExaminationValueGate (some 49999) = false := rfl
example : article229PretrialExaminationValueGate (some 50000) = true := rfl
example : article229ShorterLimitApplies false (some 100000) = false := rfl
example : article229DurationPermitted true true false 240 = true := rfl
example : article229DurationPermitted true true false 241 = false := rfl
example : article229DurationPermitted false true false 420 = true := rfl
example : article230CourtMayTerminateAndRuleOnCosts false true = false := rfl
example : article231ExpertEvidenceWithinMission .accountsOrOtherData true false true = false := rfl
example : article232ExpertAgreementTimely false true true = true := rfl
example : article232OpinionCountPermitted 2 false = false := rfl
example : article233CourtResolvesDisagreement ⟨true, true, false, true⟩ = true := rfl
example : article233JointExpertMayRequireBeforeReportDeposit true = true := rfl
example : article233SolidaryActionForFeesAvailable true false = true := rfl
example : article234CourtMayAppoint true true = true := rfl
example : article234OrderRequirementsMet ⟨true, true, true, true, false⟩ = false := rfl
example : article235ExpertOutputCompliant true false true = true := rfl
example : article235InformationAndDeadlinesCompliant true false true = false := rfl
example : article235DirectiveRequestCompliant true true = true := rfl
example : article235MayRequireOath true true = true := rfl
example : article235ModelDeclarationCompliant true = true := rfl
example : article236CourtAppointedExpertMayGather true (.takeSwornTestimony false) = false := rfl
example : article236TestimonyHandledProperly true false = false := rfl
example : article236OperationalNoticeCompliant 5 true = true := rfl
example : article237ReplacementOrDisavowalAvailable true false true = true := rfl

end QuebecLaw.CivilProcedure
