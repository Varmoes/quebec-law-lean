import QuebecLaw.Successions.IntestateDevolutionAndKinship

namespace QuebecLaw.Successions

example : article652CreditorsMayChallengeRenunciation true false true = false := rfl
example : article652CreditorsAcceptanceEffect 100 = ⟨100, false⟩ := rfl
example : article653DevolutionRoute false false = .fallsToStateForWantOfHeir := rfl
example : article653CoveredSpouseRelationship .parentalUnion = true := rfl
example : article654SpouseHeirshipNotDependentOnRenunciation .parentalUnion = true := rfl
example : article655KinshipBasedOnFiliation .adoptiveFiliation = true := rfl
example : (SuccessionKinshipDistance.direct 3).degrees = 3 := rfl
example : article658DirectLineDirection false = .ascentToAncestors := rfl
example : article658_1FirstDegreeDescendantTreatment true false = false := rfl
example : article658_1JudgmentIsRecognizedMeansOfProof true = true := rfl
example : article658_2CourtMayOrderAnalysis true false = false := rfl
example : SuccessionAnalysisOrderConditions.article658_2MeetsModeledRequirements
    ⟨true, true, true, true, false⟩ = false := rfl
example : article658_2CourtMayDrawNegativePresumption true true = true := rfl
example : (SuccessionKinshipDistance.collateral 2 3).degrees = 5 := rfl
example : article660RepresentationGroundMet true true .ascendantDiedAtSameTimeAsDeceased =
    true := rfl

end QuebecLaw.Successions
