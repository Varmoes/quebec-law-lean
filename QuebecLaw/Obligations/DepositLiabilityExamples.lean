import QuebecLaw.Obligations.DepositLiability

namespace QuebecLaw.Obligations

example : article2288RepresentativeDuty true true true true (.priceReceived 1000) =
    some (.returnPriceReceived 1000) := rfl
example : article2288RepresentativeDuty true true true true .priceUnpaid =
    some .assignClaimAgainstBuyer := rfl
example : article2288RepresentativeDuty true true true false .priceUnpaid = none := rfl

example : article2289DepositaryLiableForLoss .gratuitousNotRequiredByDepositary true true false =
    true := rfl
example : article2289DepositaryLiableForLoss .gratuitousNotRequiredByDepositary true false false =
    false := rfl
example : article2289DepositaryLiableForLoss .onerousOrRequiredByDepositary true false false =
    true := rfl
example : article2289DepositaryLiableForLoss .onerousOrRequiredByDepositary true true true =
    false := rfl

example : article2290CourtMayReduceDamages true false = true := rfl
example : article2290CourtMayReduceDamages false true = true := rfl
example : article2290CourtMayReduceDamages false false = false := rfl

example : article2291RestitutionPlace "Québec" none = "Québec" := rfl
example : article2291RestitutionPlace "Québec" (some "Lévis") = "Lévis" := rfl

example : article2292RestitutionCostBearer true false true = .depositary := rfl
example : article2292RestitutionCostBearer false false false = .depositor := rfl
example : article2292RestitutionCostBearer false true false = .depositary := rfl
example : article2292RestitutionCostBearer false true true = .depositor := rfl

private def assessedAmounts : Article2293Amounts := ⟨10, 25, 30⟩

example : assessedAmounts.totalOwed = 65 := by decide
example : assessedAmounts.mayRetainUntilPaid 64 = true := by decide
example : assessedAmounts.mayRetainUntilPaid 65 = false := by decide
example : article2294PrematureRestitutionIndemnityOwed true true = true := rfl
example : article2294PrematureRestitutionIndemnityOwed false true = false := rfl
example : article2294PrematureRestitutionIndemnityOwed true false = false := rfl

example : article2295IsNecessaryDeposit .accident true = true := rfl
example : article2295IsNecessaryDeposit .superiorForce true = true := rfl
example : article2295IsNecessaryDeposit .other true = false := rfl
example : article2295IsNecessaryDeposit .accident false = false := rfl
example : article2296MayRefuseNecessaryDeposit true = true := rfl
example : article2296MayRefuseNecessaryDeposit false = false := rfl
example : article2296DepositaryLiableForLoss true true = true := rfl
example : article2296DepositaryLiableForLoss true false = false := rfl
example : article2297PresumedNecessaryDeposit true = true := rfl

end QuebecLaw.Obligations
