import QuebecLaw.StudentFinancialAssistance.Provisions001To039

namespace QuebecLaw.StudentFinancialAssistance.Provisions001To039

example : fullTimeLoanAmountComplies ⟨True⟩ 1000 0 100 300 400 800 600 := by
  simp [fullTimeLoanAmountComplies, partTimeUnderPartTimeProgramDivision, Nat.min_def]

example : partTimeUnderPartTimeProgramDivision ⟨True⟩ .secondary 75 6 0 := by
  simp [fullTimeLoanAmountComplies, partTimeUnderPartTimeProgramDivision, Nat.min_def]

example : ¬ partTimeUnderPartTimeProgramDivision ⟨True⟩ .secondary 75 5 0 := by
  simp [fullTimeLoanAmountComplies, partTimeUnderPartTimeProgramDivision, Nat.min_def]

example : ¬ ministerSubrogatedAfterRepayment ⟨True⟩ True True := by
  simp [ministerSubrogatedAfterRepayment]

end QuebecLaw.StudentFinancialAssistance.Provisions001To039
