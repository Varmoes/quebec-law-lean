import QuebecLaw.UniversityPensionRestructuring.Provisions001To050

namespace QuebecLaw.UniversityPensionRestructuring.Provisions001To050

example : ordinaryActiveContributionShare 4500 True := by
  simp [ordinaryActiveContributionShare]

example : ¬ ordinaryActiveContributionShare 5001 True := by
  simp [ordinaryActiveContributionShare]

example : ¬ restructuringCostTrigger 21 100 2100 := by
  simp [restructuringCostTrigger]

example : deficiencyContributionCaps 40 20 100 40 := by
  simp [deficiencyContributionCaps]

example : ¬ deficiencyContributionCaps 41 20 100 40 := by
  simp [deficiencyContributionCaps]

example : nonConsolidableEmployerDeficiency 60 45 = 45 := rfl

example : ¬ arbitratorAppointmentTrigger True True False False := by
  simp [arbitratorAppointmentTrigger]

example : ¬ inApplicableEdition False (retireeNoticeMinimumDays 60) := by
  simp [inApplicableEdition]

end QuebecLaw.UniversityPensionRestructuring.Provisions001To050
