import QuebecLaw.HydroQuebec.Provisions045To088

namespace QuebecLaw.HydroQuebec.Provisions045To088

example : ¬ remoteBoardParticipationPermitted True False True := by
  simp [remoteBoardParticipationPermitted]

example : ¬ ordinaryExecutiveAppointmentCompliant True True True 6 := by
  simp [ordinaryExecutiveAppointmentCompliant]

example : recognizedFrenchExecutiveTitle True "président et chef de la direction" := by
  simp [recognizedFrenchExecutiveTitle]

example : ¬ ordinaryDividendDeclarationCompliant True True 31 100 100 := by
  simp [ordinaryDividendDeclarationCompliant]

example : generationsFundDividendAllocation True True True 600000000 600000000 True := by
  unfold generationsFundDividendAllocation
  decide

example : ¬ generationsFundDividendAllocation True True True 600000000 599000000 True := by
  unfold generationsFundDividendAllocation
  decide

example : distributableSurplusRelationship True 100 75 := by
  unfold distributableSurplusRelationship
  decide

example : capitalizationRateRelationship True 300 600 100 1 4 := by
  unfold capitalizationRateRelationship
  decide

example : ¬ capitalizationRateRelationship True 100 0 100 1 4 := by
  unfold capitalizationRateRelationship
  decide

example : ¬ annualFinancialReportsTablingTimely False 15 True := by
  simp [annualFinancialReportsTablingTimely]

end QuebecLaw.HydroQuebec.Provisions045To088
