import QuebecLaw.CorrectionalPeaceOfficersPension.Provisions001To110

namespace QuebecLaw.CorrectionalPeaceOfficersPension.Provisions001To110

example : tenYearQualification ⟨True⟩ 10 := ⟨True.intro, by decide⟩

example : ¬ maternityLeaveContributionFreeCap ⟨True⟩ True 136 := by
  intro h
  have impossible : ¬ ((136 : Std.Internal.Rat) ≤ 135) := by decide
  exact impossible h.2.2

example : annualPensionAfter2009 ⟨True⟩ True 100000 80000 8 2 20700 :=
  ⟨True.intro, True.intro, by decide⟩

example : under65PensionIncrease ⟨True⟩ 64 80000 2 300 :=
  ⟨True.intro, by decide, by decide⟩

example : adjustedSalary200DayBasis ⟨True⟩ 50000 100 (1/2) 500 12000 :=
  ⟨True.intro, by decide⟩

example : ¬ adjustedSalary200DayBasis ⟨False⟩ 50000 100 (1/2) 500 12000 := by
  intro h
  exact h.1

end QuebecLaw.CorrectionalPeaceOfficersPension.Provisions001To110
