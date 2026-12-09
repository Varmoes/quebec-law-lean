import QuebecLaw.Obligations.MarineInsuranceMultiplePolicies

namespace QuebecLaw.Obligations

example : article2621OverInsuredByDoubleInsurance 2 101 100 true = true := rfl
example : article2621OverInsuredByDoubleInsurance 2 100 100 true = false := rfl
example : article2622MayChoosePaymentOrder true = true := rfl
example : article2622ReceiptsWithinLimit 101 100 = false := rfl
example : article2623BasisAfterCredit (.contractValuation 100) 40 = 60 := rfl
example : article2623BasisAfterCredit (.fullInsurableValue 100) 110 = 0 := rfl
example : article2624ExcessHeldForInsurers 130 100 = 30 := rfl
example : article2625ContributionShare 60 20 60 = some ⟨1200, 80⟩ := rfl
example : article2625ContributionShare 100 0 0 = none := rfl
example : article2625ContributionShare 100 20 60 = none := rfl
example : article2625RecourseForExcess 25 ⟨2000, 80⟩ = false := rfl
example : article2625RecourseForExcess 26 ⟨2000, 80⟩ = true := rfl
example : article2626SelfInsuredBalance 100 80 = 20 := rfl
example : article2627MutualMarineInsurance 1 true = false := rfl
example : article2627MutualMarineInsurance 2 true = true := rfl
example : article2627SectionRuleApplies true true = false := rfl
example : article2627SectionRuleApplies true false = true := rfl
example : article2627MaySubstitutePremiumArrangement true true = true := rfl
example : article2628StipulationNull true = true := rfl
example : article2628DirectActionTargets false = [] := rfl

end QuebecLaw.Obligations
