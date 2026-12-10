import QuebecLaw.DepositProtection.ImplementationAmendments2020LaterClauses

namespace QuebecLaw.DepositProtection.ImplementationAmendments2020LaterClauses

example : clauseCommencement 25 1 = 20200430 := rfl
example : clauseCommencement 26 3 = 20210430 := rfl
example : clauseCommencement 32 5 = 20210430 := rfl
example : premiumFractionDenominator 20210429 = 25 := rfl
example : premiumFractionDenominator 20210430 = 20 := rfl
example : sectionDestinations 42 = [[37, 1], [37, 2]] := rfl
example : accruedInterestFraction 3000 15 30 = some (45000, 30) := rfl
example : accruedInterestFraction 3000 15 0 = none := rfl
example : netAfterRestrictionOrHold 10000 3500 4000 = 6000 := rfl

example : ¬ technologyLogoDutyMet True True False True :=
  fun compliant => (compliant trivial).1 trivial

example : planDescriptionDutyMet True False False True := fun _ => Or.inr (Or.inr trivial)

example : ¬ trustDepositDeemedSeparate True True True .tfsa :=
  fun separate => separate.2.2 ⟨trivial, Or.inr (Or.inr (Or.inr rfl))⟩

example : trustDepositDeemedSeparate True True True .resp := by
  refine ⟨trivial, trivial, ?_⟩
  rintro ⟨_, h | h | h | h⟩ <;> contradiction

end QuebecLaw.DepositProtection.ImplementationAmendments2020LaterClauses
