import QuebecLaw.Obligations.DamageInsuranceCoverage

namespace QuebecLaw.Obligations

example : article2463RepairAmount 100 60 = 60 := rfl
example : article2463RepairAmount 30 60 = 30 := rfl
example : article2464CoverageRemains .superiorForce true = false := rfl
example : article2464CoverageRemains (.insuredFault false) false = true := rfl
example : article2464CoverageRemains (.insuredFault true) false = false := rfl
example : article2464CoverageRemains .actOfOtherPersonForWhomInsuredMustMakeReparation false =
    true := rfl
example : article2464CoInsuredRetainsCoverage true false = true := rfl
example : article2465InsurerNotBound true false = false := rfl
example : article2465InsurerNotBound true true = true := rfl
example : (Article2466RiskChangeFacts.mk true false true false).article2411Applies = false := rfl
example : (Article2466RiskChangeFacts.mk true true true true).article2411Applies = false := rfl
example : (Article2466RiskChangeFacts.mk true true true false).proportionalIndemnity
    false false 1000 60 100 = some ⟨60000, 100⟩ := rfl
example : article2467InsurerMayCancelOrProposeWrittenRate true = true := rfl
example : article2467PolicyCeasesForFailureToAcceptOrPay true true true true false = true := rfl
example : article2467PolicyCeasesForFailureToAcceptOrPay true true false true false = false := rfl
example : article2467PolicyCeasesForFailureToAcceptOrPay true false true true false = false := rfl
example : article2467InsurerDeemedToAcquiesce true true false = true := rfl
example : article2468UnoccupancyDoesNotAggravate false 30 = true := rfl
example : article2468UnoccupancyDoesNotAggravate false 31 = false := rfl
example : article2468UnoccupancyDoesNotAggravate true 31 = true := rfl
example : article2468TradesDoNotAggravate true 31 = false := rfl
example : article2469PremiumAccrues false false = false := rfl
example : article2469PremiumAccrues true true = false := rfl
example : article2469PremiumActionAvailable true = true := rfl
example : article2469PremiumDeductionAvailable true false = false := rfl

end QuebecLaw.Obligations
