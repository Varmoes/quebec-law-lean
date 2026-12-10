import QuebecLaw.PrescriptionDrugInsurance.RepealSchedule

namespace QuebecLaw.PrescriptionDrugInsurance

example : ¬ scheduleRepealsSection True True 119 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : scheduleRepealsSection True True 1 := by
  unfold scheduleRepealsSection exceptedSections
  decide

example : ¬ scheduleRepealsSection False True 1 := by simp [scheduleRepealsSection]

end QuebecLaw.PrescriptionDrugInsurance
