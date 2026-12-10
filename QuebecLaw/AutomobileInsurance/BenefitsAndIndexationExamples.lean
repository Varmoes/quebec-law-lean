import QuebecLaw.AutomobileInsurance.BenefitsAndIndexation

namespace QuebecLaw.AutomobileInsurance.BenefitsAndIndexation

example : spouseIndemnityBase 20000 = 148605 := rfl

example : spouseIndemnityBase 50000 = 250000 := rfl

example : careIndemnityWeeklyFloor 4 = some 647 := rfl

example : ¬ mayElectAlternativeIndemnity 180 True := by
  simp [mayElectAlternativeIndemnity]

example : ¬ qualifiesForInitialCareExpenseReimbursement True True True False False := by
  simp [qualifiesForInitialCareExpenseReimbursement]

example : nonPecuniaryIndemnityExcluded 24 := Nat.le_refl 24

end QuebecLaw.AutomobileInsurance.BenefitsAndIndexation
