import QuebecLaw.StudentFinancialAssistance.Regulation100To123

namespace QuebecLaw.StudentFinancialAssistance.Regulation100To123

example : ¬ guaranteeCertificateAmountPrerequisiteMet ⟨True⟩ 99 := by
  simp [guaranteeCertificateAmountPrerequisiteMet]

example : guaranteeCertificateAmountPrerequisiteMet ⟨True⟩ 100 := by
  simp [guaranteeCertificateAmountPrerequisiteMet]

example : loanOverpaymentRecoveryAmountComplies ⟨True⟩ 7000 3000 4000 2000 := by
  simp [loanOverpaymentRecoveryAmountComplies, Nat.max_def]

example : recoveryScheduleDurationComplies ⟨True⟩ 4001 3 := by
  simp [recoveryScheduleDurationComplies]

example : ¬ advanceAssistanceWithinAuthority ⟨True⟩ True True False true 500 := by
  simp [advanceAssistanceWithinAuthority]

end QuebecLaw.StudentFinancialAssistance.Regulation100To123
