import QuebecLaw.FinancialCooperatives.InvestmentLimitsAndSecurityFunds

open QuebecLaw.FinancialCooperatives.InvestmentLimitsAndSecurityFunds

example : generalPolicyAppliesToFund .french True False := ⟨trivial, id⟩

example : ¬ generalPolicyAppliesToFund .english True False := fun h => h.2

example : ¬ ordinarySecuritiesLimitExceeded 3000 3000 := by simp [ordinarySecuritiesLimitExceeded]

example : ordinaryCoOwnershipBandProhibited 5000 := ⟨by decide, by decide⟩

example : ¬ ordinaryCoOwnershipBandProhibited 5001 := by simp [ordinaryCoOwnershipBandProhibited]

example : ¬ acquisitionException True False True False := fun h => h.2 trivial

example : rightOfActionExercisable False True True False False :=
  Or.inr (Or.inl ⟨trivial, trivial⟩)

example : legalPersonNameRestriction False False := False.elim
