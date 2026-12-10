import QuebecLaw.StudentFinancialAssistance.Regulation001To025

namespace QuebecLaw.StudentFinancialAssistance.Regulation001To025

private def applicable : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : maximumIncomeProtection applicable 3 5400 :=
  ⟨trivial, by decide⟩

example : scholarshipIncome applicable 8000 500 :=
  ⟨trivial, by decide⟩

example : familyContributionDivision applicable 2 700 350 :=
  ⟨trivial, by decide, by decide⟩

example : shortEnrollmentFamilyContribution applicable 7 800 700 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ shortEnrollmentFamilyContribution applicable 8 800 800 := by
  intro h
  exact absurd h.2.1 (by decide)

example : quebecUniversityNoFamilyContribution applicable 3 45 True True True :=
  ⟨trivial, trivial, trivial, by decide, Or.inl ⟨trivial, by decide⟩⟩

example : ¬ expenseAllocationFirstStudyMonth applicable true 16 True := by
  simp [expenseAllocationFirstStudyMonth, applicable]

example : ¬ maximumIncomeProtection inapplicable 3 5400 := by
  simp [maximumIncomeProtection, inapplicable]

end QuebecLaw.StudentFinancialAssistance.Regulation001To025
