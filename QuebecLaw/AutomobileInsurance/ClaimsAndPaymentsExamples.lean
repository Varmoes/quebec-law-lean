import QuebecLaw.AutomobileInsurance.ClaimsAndPayments

namespace QuebecLaw.AutomobileInsurance.ClaimsAndPayments

example : ¬ salaryAttestationTimely True True 7 := by simp [salaryAttestationTimely]

example : ¬ incomeReplacementTimingComplies False 6 14 := by simp [incomeReplacementTimingComplies]

example : ¬ semiannualPaymentAvailable False 3000 := by simp [semiannualPaymentAvailable]

example : custodyReductionPercentage 4 = 10 := rfl

end QuebecLaw.AutomobileInsurance.ClaimsAndPayments
