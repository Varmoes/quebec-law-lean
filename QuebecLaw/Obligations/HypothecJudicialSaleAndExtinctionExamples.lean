import QuebecLaw.Obligations.HypothecJudicialSaleAndExtinction

namespace QuebecLaw.Obligations

example : HypothecJudicialSaleOrderFacts.article2791RequirementsMet
    ⟨true, true, true, false, true⟩ = false := rfl
example : article2791UpsetPriceProcessMet true false = false := rfl
example : article2792CreditorMayRequireSaleSubjectToOwnHypothec = false := rfl
example : article2793SellerMustReportSteps true = true := rfl
example : article2793SellerDutiesMet true false true = false := rfl
example : article2794RightPurged true false = false := rfl
example : article2795PropertyGroundForExtinction .expropriated false = false := rfl
example : article2795PropertyGroundForExtinction .expropriated true = true := rfl
example : article2796ContinuesAsImmovableHypothec true false = false := rfl
example : article2797ExtinguishedByExtinctionOfObligation true true false = false := rfl
example : article2797ExtinguishedByExtinctionOfObligation true true true = true := rfl
example : article2798RegistrationLimitReached 9 = false := rfl
example : article2798RegistrationLimitReached 10 = true := rfl
example : article2798PledgeExtinguished false = false := rfl
example : article2799RegistrationLimitReached 30 none = true := rfl
example : article2799RegistrationLimitReached 30 (some .lifeAnnuity) = false := rfl
example : article2800SyndicateHypothecExtinguished 3 false = true := rfl
example : article2800SyndicateHypothecExtinguished 3 true = false := rfl
example : article2801LaterRankingHypothecExtinguished true none = false := rfl
example : article2801LaterRankingHypothecExtinguished true (some .judgmentOfSurrender) = true := rfl
example : article2802OtherGroundForExtinction true = true := rfl

end QuebecLaw.Obligations
