import QuebecLaw.Obligations.MarineInsurancePremiumReturns

namespace QuebecLaw.Obligations

example : article2538PremiumReturn .totalFailureOfApportionablePart false = .proportionate := rfl
example : article2538PremiumReturn .total true = .none := rfl
example : article2539PremiumReturnDue false true false false = true := rfl
example : article2539PremiumReturnDue true false false true = false := rfl
example : article2540PremiumReturn .partNeverExposed false false = .proportionate := rfl
example : article2540PremiumReturn .noneExposed true false = .none := rfl
example : article2540PremiumReturn .noneExposed true true = .full := rfl
example : article2541PremiumReturnDue true true false = false := rfl
example : article2542ProportionatePremiumReturnDue false true false false = true := rfl
example : article2542ProportionatePremiumReturnDue false true true false = false := rfl
example : article2542ProportionatePremiumReturnDue false true false true = false := rfl
example : article2543RetentionAmount 20 10 5 true false = 35 := rfl
example : article2543RetentionAmount 20 10 5 true true = 30 := rfl
example : article2544AcknowledgementConclusive true false true = true := rfl
example : article2544AcknowledgementConclusive true false false = false := rfl

end QuebecLaw.Obligations
