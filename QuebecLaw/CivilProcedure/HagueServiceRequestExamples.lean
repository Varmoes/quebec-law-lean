import QuebecLaw.CivilProcedure.HagueServiceRequest

namespace QuebecLaw.CivilProcedure.HagueService

example : article1ConventionApplies true true true .judicial = true := rfl
example : article1ConventionApplies true true false .extrajudicial = false := rfl
example : Article2CentralAuthorityFacts.requirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : Article3RequestFacts.requirementsMet ⟨true, true, true, true, false, true⟩ =
    false := rfl
example : Article3RequestFacts.requirementsMet ⟨true, true, true, true, true, true⟩ =
    true := rfl
example : article3LegalisationOrEquivalentFormalityRequired = false := rfl
example : article4CentralAuthorityMustNotifyObjections true = true := rfl
example : article4ObjectionNoticeRequirementsMet true false = false := rfl
example : article5OrdinaryServiceMethodPermitted (.applicantsParticularMethod false) =
    false := rfl
example : article5OrdinaryServiceActorAuthorized true = true := rfl
example : article5VoluntaryDeliveryPermitted true true = false := rfl
example : article5VoluntaryDeliveryPermitted true false = true := rfl
example : article5MayRequireOfficialLanguage true = true := rfl
example : article5OfficialLanguageRequirementMet true false = false := rfl
example : article5SummaryServiceRequirementMet true = true := rfl
example : article6CertificateRequirementsMet .dulyDesignatedJudicialAuthority true true
    (.served false) = false := rfl
example : article6CertificateRequirementsMet .addressedStateCentralAuthority true true
    (.notServed true) = true := rfl
example : article6ApplicantMayRequireCountersignature .dulyDesignatedNonJudicialAuthority =
    true := rfl
example : article6ApplicantMayRequireCountersignature .dulyDesignatedJudicialAuthority =
    false := rfl
example : article6CountersignatureAcceptedWhenRequired true false = false := rfl
example : article7PrintedTermsRequirementMet false = false := rfl
example : article7AdditionalPrintedLanguagePermitted true = true := rfl
example : article7BlankLanguagePermitted .languageOfStateAddressed = true := rfl
example : article7BlankLanguagePermitted .other = false := rfl

end QuebecLaw.CivilProcedure.HagueService
