import QuebecLaw.Obligations.InsuranceRepresentations

namespace QuebecLaw.Obligations

example :
    (InsuranceDisclosureFacts.mk .client true true true false).article2408DisclosureRequired =
      false := rfl
example :
    (InsuranceDisclosureFacts.mk .client true true true true).article2408DisclosureRequired =
      true := rfl
example :
    InsuranceDisclosureFacts.article2408DisclosureRequired
      ⟨.insured false, true, true, false, true⟩ = false := rfl
example : article2409DeemedProperPerformance true false true = false := rfl
example : article2410NullityGround true true false = true := rfl
example : article2410NullityGround true true true = false := rfl
example : article2410NullityGround true true
    (article2411PreservesProportionalLiability false false) = false := rfl
example : article2411ProportionalIndemnity false false 1000 60 100 = some ⟨60000, 100⟩ := rfl
example : article2411ProportionalIndemnity true false 1000 60 100 = none := rfl
example : article2411ProportionalIndemnity false false 1000 60 0 = none := rfl
example : article2412CoverageSuspended true false true = false := rfl
example : article2412CoverageSuspended true false false = true := rfl
example : article2413TestimonyMayShowDiscrepancy .insuranceBrokerEnteredOrSuggested = true := rfl
example : article2414ClauseNull true true false false = true := rfl
example : article2414ClauseNull false true false false = false := rfl
example : article2414ClauseNull false false true false = true := rfl

end QuebecLaw.Obligations
