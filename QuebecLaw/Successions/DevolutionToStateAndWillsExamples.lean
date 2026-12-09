import QuebecLaw.Successions.DevolutionToStateAndWills

namespace QuebecLaw.Successions

example : article694CourtSetsReductionPaymentTerms false = true := rfl
example : article694CourtMayOrderPaymentInKind = false := rfl
example : article694DebtorDischargedByDelivery true = true := rfl
example : article695LiberalityValue (.reinvested 30) = 30 := rfl

example : article696StateTakesByLaw false true true true = false := rfl
example : article696TestamentaryProvisionWithoutEffect true true = false := rfl
example : article697StateSeized false true false = false := rfl
example : article697StateSeized true false false = true := rfl
example : article697MaximumStateLiability 50 75 = 50 := by decide

example : article698MustKeepPropertySeparate true = true := rfl
example : article699RevenueMinisterActsAsLiquidator true false = false := rfl
example : article699InventoryAndSeisinNoticeRequirements true ⟨true, false⟩ = false := rfl
example : article700EndOfLiquidationRequirements true false true ⟨true, true⟩ = false := rfl

example : article701HeirMayRecoverResidue true .dateHeirRightArose 99 99 = true := by decide
example : article701HeirMayRecoverResidue true .successionOpening 100 99 = false := by decide
example : (article701RecoveryInterest 5).accrualStartDay = 5 := rfl

example : article702DamagesClaimReserved (article702HeirTakesAsIs true true) false = false := rfl
example : article703MayProvideDifferentDevolution false = false := rfl
example : article704GeneralWillElements 2 true true true true true = false := by decide
example : article705LimitedContentsSuffice [.revocation] = true := rfl
example : article706AbdicationBarred .makeWill false = true := rfl
example : article706AbdicationBarred .revokeTestamentaryProvisions true = false := rfl

end QuebecLaw.Successions
