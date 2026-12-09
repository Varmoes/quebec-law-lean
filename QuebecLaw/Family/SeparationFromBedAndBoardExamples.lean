import QuebecLaw.Family.SeparationFromBedAndBoard

namespace QuebecLaw.Family

example : article493GroundForSeparation false = false := rfl
example : MaritalCommunityBreakdownFacts.article494ListedGround ⟨false, false, true, true⟩ =
    false := rfl
example : MaritalCommunityBreakdownFacts.article494ListedGround ⟨false, true, true, true⟩ =
    true := rfl
example : article495MayApplyWithoutDisclosingGround true = true := rfl
example : article495CourtGrantsWithAgreement true true false = false := rfl
example : SeparationCourtRole.protectChildInterestsAndRights ∈ article496CourtRoles := by decide
example : article497ApplicationBySpousesAllowed true = true := rfl
example : article498TestimonyEffect true true = .additionalProofRequired := rfl
example : article498TestimonyEffect true false = .testimonyMaySuffice := rfl
example : article499ApplicationReleasesCommunityObligation true = true := rfl
example : article500AvailableMeasures.length = 2 := rfl
example : article501ChildMaintenanceToBeFixed = .fixChildMaintenanceContributions := rfl
example : SeparationProvisionalMeasure.orderProvisionForProceedingCosts ∈
    article502AvailableMeasures := by decide
example : article503ProvisionalMeasureReviewAvailable false = false := rfl
example : article504CourtMayAdjourn false true false = true := rfl
example : article505ProceedingEnds true = true := rfl
example : article505FreshApplicationRoute false = false := rfl
example : article506CohabitationAloneCannotRaisePresumption 89 = true := rfl
example : article506CohabitationAloneCannotRaisePresumption 90 = false := rfl
example : article507SeparationEffect = ⟨true, true⟩ := rfl
example : article508PropertyEffectDate false true = none := rfl
example : article508PropertyEffectDate true true = some .cessationOfCommunityOfLife := rfl
example : article508PropertyEffectDate true false = some .applicationDate := rfl

end QuebecLaw.Family
