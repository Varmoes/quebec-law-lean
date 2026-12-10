import QuebecLaw.SchoolElections.Provisions271To360

namespace QuebecLaw.SchoolElections.Provisions271To360

example : challengePresentationDeadline True True 30 := by
  simp [challengePresentationDeadline]

example : ¬ challengePresentationDeadline True True 31 := by
  simp [challengePresentationDeadline]

example : ¬ corruptPracticeNullity True True False True True True := by
  simp [corruptPracticeNullity]

example : corruptPracticeNullity True True True True True True := by
  simp [corruptPracticeNullity]

example : ¬ largeMonetaryContribution True False 10000 := by
  simp [largeMonetaryContribution]

example : largeMonetaryContribution True False 9999 := by
  simp [largeMonetaryContribution]

example : electorLoanAndSuretyLimit True 700000 300000 := by
  simp [electorLoanAndSuretyLimit]

example : ¬ electorLoanAndSuretyLimit True 700000 300001 := by
  simp [electorLoanAndSuretyLimit]

example : parentSeatBaseExpenseCap True 1000 219000 := by
  simp [parentSeatBaseExpenseCap]

example : ¬ parentSeatBaseExpenseCap False 1000 219000 := by
  simp [parentSeatBaseExpenseCap]

end QuebecLaw.SchoolElections.Provisions271To360
