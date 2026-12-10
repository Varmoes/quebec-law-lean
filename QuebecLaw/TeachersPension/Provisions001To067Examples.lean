import QuebecLaw.TeachersPension.Provisions001To067

namespace QuebecLaw.TeachersPension.Provisions001To067

example : teacherReturnWithin180Days True True 180 := by
  simp [teacherReturnWithin180Days]

example : ¬ teacherReturnWithin180Days True True 181 := by
  simp [teacherReturnWithin180Days]

example : ¬ ordinaryUnpaidAbsenceRedemptionThreshold True True True False 30 0 := by
  simp [ordinaryUnpaidAbsenceRedemptionThreshold]

example : ordinaryUnpaidAbsenceRedemptionThreshold True True True True 0 21 := by
  simp [ordinaryUnpaidAbsenceRedemptionThreshold]

example : historicalMaternityServiceCreditCeilings True True True True 90 := by
  simp [historicalMaternityServiceCreditCeilings]

example : ¬ historicalMaternityServiceCreditCeilings True True True True 91 := by
  simp [historicalMaternityServiceCreditCeilings]

example : initialPhasedRetirementAgreement True True True True 5 40 := by
  simp [initialPhasedRetirementAgreement]

example : ¬ initialPhasedRetirementAgreement True True True True 5 39 := by
  simp [initialPhasedRetirementAgreement]

example : ¬ paidTraineeServiceApplicationCutoff True True 20110701 := by
  simp [paidTraineeServiceApplicationCutoff]

example : ¬ paidTraineeServiceApplicationCutoff False True 20110630 := by
  simp [paidTraineeServiceApplicationCutoff]

end QuebecLaw.TeachersPension.Provisions001To067
