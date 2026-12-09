import QuebecLaw.PublicationOfRights.Rank

namespace QuebecLaw.PublicationOfRights

example : article2945DefaultRankTime (.authorizedDelivery 11) = some 11 := rfl
example : article2946AcquirerHasPriority true 4 8 = true := rfl
example : article2947RankConcurrently true false true = false := rfl
example : article2948RankKey 3 (some 5) = some (5, 3) := rfl
example : article2948RankKey 3 none = none := rfl
example : article2949FilingForSubsequentlyAcquiredImmovable false =
    .constitutingActSummaryDescribingAsset := rfl
example : article2949RankTime (some 7) = some 7 := rfl
example : article2950RankTime true false (some 9) = none := rfl
example : IncorporatedMovableHypothecNotice.article2951RequirementsMet
    ⟨true, true, false, true⟩ = false := rfl
example : article2951EarlierEntryHasPriority 2 4 = true := rfl
example : article2952ConstructionPriorityCeiling true 70 50 = 50 := rfl
example : article2952ConcurrentWeight 20 = 20 := rfl
example : article2953TransformedMovableRankTime false (some 3) = none := rfl
example : article2953TransformedMovableRankTime true (some 3) = some 3 := rfl
example : article2953ConcurrentWeight 10 = 10 := rfl
example : article2954SellerPriority true (some 15) = true := rfl
example : article2954SellerPriority true (some 16) = false := rfl
example : article2955RankTime false 2 (some 9) = some 9 := rfl
example : article2955RankTime true 2 (some 9) = some 2 := rfl
example : article2956RankCessionRequirementsMet true false = false := rfl
example : article2956MaximumRankExchange 80 120 = 80 := rfl

end QuebecLaw.PublicationOfRights
