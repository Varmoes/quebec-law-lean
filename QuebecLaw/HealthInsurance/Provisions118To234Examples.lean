import QuebecLaw.HealthInsurance.Provisions118To234

namespace QuebecLaw.HealthInsurance.Provisions118To234

example : dispenserContestDeadline True 10 70 := by
  simp [dispenserContestDeadline]

example : ¬ dispenserContestDeadline True 10 71 := by
  simp [dispenserContestDeadline]

example : dispenserRecoveryCharge True True True True 100 50 := by
  unfold dispenserRecoveryCharge
  decide

example : dispenserRecoveryCharge True True True True 200000 10000 := by
  unfold dispenserRecoveryCharge
  decide

example : ¬ dispenserRecoveryCharge True True False True 100 50 := by
  simp [dispenserRecoveryCharge]

example : immigrationStatusInformationBar True True True True False False := by
  simp [immigrationStatusInformationBar]

example : ¬ immigrationStatusInformationBar True True True True False True := by
  simp [immigrationStatusInformationBar]

example : researchScholarshipFundingCeiling True 25000 100 := by
  simp [researchScholarshipFundingCeiling]

example : ¬ researchScholarshipFundingCeiling True 25000 101 := by
  simp [researchScholarshipFundingCeiling]

end QuebecLaw.HealthInsurance.Provisions118To234
