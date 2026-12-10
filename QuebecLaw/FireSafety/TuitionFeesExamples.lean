import QuebecLaw.FireSafety.TuitionFees

namespace QuebecLaw.FireSafety.TuitionFees

example : feePayable ⟨True⟩ .adaptedFirefighterI 2057 := by
  simp [feePayable, feeInDollars]

example : ¬ feePayable ⟨True⟩ .firefighterIOptionalOnlineTheory 1781 := by
  simp [feePayable, feeInDollars]

example : ¬ feePayable ⟨False⟩ .pumperOptionalOnlineTheory 323 := by
  simp [feePayable, feeInDollars]

end QuebecLaw.FireSafety.TuitionFees
