import QuebecLaw.ConsumerProtection.InvestigationsAndPermits

namespace QuebecLaw.ConsumerProtection.InvestigationsAndPermits

example : orderObservationProcedureComplies False False True True 10 := by
  simp [orderObservationProcedureComplies]

example : ¬ orderObservationProcedureComplies True True False False 9 := by
  simp [orderObservationProcedureComplies]

example : mayContestFinancialAuthorityOrder 30 True True := by
  simp [mayContestFinancialAuthorityOrder]

example : ¬ maySeekCreditChargeRelief True False True False := by
  simp [maySeekCreditChargeRelief]

example : ¬ mayRefuseVehiclePermitForRecentConviction True True True True := by
  simp [mayRefuseVehiclePermitForRecentConviction]

example : ¬ mayExerciseOfficeDelegatedPower True False True := by
  simp [mayExerciseOfficeDelegatedPower]

end QuebecLaw.ConsumerProtection.InvestigationsAndPermits
