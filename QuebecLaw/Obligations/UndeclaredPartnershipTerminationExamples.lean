import QuebecLaw.Obligations.UndeclaredPartnershipTermination

namespace QuebecLaw.Obligations

example : article2258Terminates .termExpired .continueAmongSurvivors = true := rfl
example : article2258Terminates .partnerDied .continueWithLegalRepresentatives = false := rfl
example : article2259PartitionAsAtDeath .continueAmongSurvivors = true := rfl
example : article2259MayClaimLaterBenefitsUnderSurvivorsClause false = false := rfl
example : article2260NoticeTerminates false true true true false = true := rfl
example : article2260NoticeTerminates true false true true true = false := rfl
example : article2261MayResiliateForCause true = true := rfl
example : article2262PowerSurvives true = true := rfl
example : article2262BindsAllDespiteTermination true true false = false := rfl
example : article2263ThirdPersonRightsUnaffected true true = true := rfl
example : article2264MayApplyForLiquidator true false true = true := rfl
example : article2265ShareValuationBy false false = .court := rfl
example : article2265MayDeferValuation .liquidator true = true := rfl
example : article2266Order = [.payDebts, .reimburseContributions, .partitionAssets] := rfl

end QuebecLaw.Obligations
