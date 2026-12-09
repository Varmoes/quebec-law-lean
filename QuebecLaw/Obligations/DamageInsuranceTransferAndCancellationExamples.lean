import QuebecLaw.Obligations.DamageInsuranceTransferAndCancellation

namespace QuebecLaw.Obligations

example : article2475AssignmentAllowed true false = false := rfl
example : article2476ContinuesFor .bankruptcy true = some .trusteeInBankruptcy := rfl
example : article2476ContinuesFor .death false = none := rfl
example : article2477InsurerCancellationEffective true 14 = false := rfl
example : article2477InsurerCancellationEffective true 15 = true := rfl
example : article2477InsuredCancellationEffective true = true := rfl
example : article2478HypothecaryNoticeRequirementMet true true 14 = false := rfl
example : article2478HypothecaryNoticeRequirementMet true true 15 = true := rfl
example : article2479EarnedPremiumMethod .insurer = .dayByDay := rfl
example : article2479EarnedPremiumMethod .insured = .shortTermRate := rfl
example : article2479Refund 100 75 = 25 := rfl
example : article2479_1PayRefundToClaimant true false = false := rfl
example : article2479_1OpposableToThirdPersons false = false := rfl
example : article2479_1EarlierNoticeHasPriority 2 5 = true := rfl

end QuebecLaw.Obligations
