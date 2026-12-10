import QuebecLaw.EnvironmentQuality.Provisions676To720

namespace QuebecLaw.EnvironmentQuality.Provisions676To720

example : ¬ ministerLiabilityExemption124 True True True True := by simp [ministerLiabilityExemption124]
example : ¬ approvalAfterPublicPeriods124_5 True 2 5 19 := by simp [approvalAfterPublicPeriods124_5]
example : approvalAfterPublicPeriods124_5 True 2 5 20 := by simp [approvalAfterPublicPeriods124_5]
example : boundaryEffectiveDay125 10 (some 20) = 25 := rfl
example : exOfficioSeat135 true = .secondViceChair := rfl
example : ¬ changeAppointmentCounts137 True True False True := by simp [changeAppointmentCounts137]
example : specialistPayor141 false = .appointingParty := rfl
example : projectMayProceed154 False False True := by simp [projectMayProceed154]

end QuebecLaw.EnvironmentQuality.Provisions676To720
