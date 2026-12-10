import QuebecLaw.HistoricalPrivateEducation.Provisions001To045

namespace QuebecLaw.HistoricalPrivateEducation.Provisions001To045

private def verifiedHistorical : Context := ⟨fun _ => True⟩
private def unverifiedHistorical : Context := ⟨fun _ => False⟩

example : commissionAppointment verifiedHistorical 9 6 True True True := by
  simp [commissionAppointment, verifiedHistorical]

example : ¬ commissionAppointment verifiedHistorical 9 5 True True True := by
  simp [commissionAppointment, verifiedHistorical]

example : adviceObligationCleared verifiedHistorical True False 90 := by
  simp [adviceObligationCleared, verifiedHistorical]

example : ¬ adviceObligationCleared verifiedHistorical True False 89 := by
  simp [adviceObligationCleared, verifiedHistorical]

example : publicInterestGrantCensus verifiedHistorical true 20 True True True := by
  simp [publicInterestGrantCensus, verifiedHistorical]

example : ¬ recognizedGrantCensus verifiedHistorical false 20 True True True := by
  simp [recognizedGrantCensus, verifiedHistorical]

example : ¬ publicInterestGrantFeeCeiling verifiedHistorical 501 1000 := by
  simp [publicInterestGrantFeeCeiling, verifiedHistorical]

example : recognizedGrantFeeCeiling verifiedHistorical 501 1000 := by
  simp [recognizedGrantFeeCeiling, verifiedHistorical]

example : ¬ recognized1990PreschoolAmount unverifiedHistorical 1990 994 := by
  simp [recognized1990PreschoolAmount, unverifiedHistorical]

end QuebecLaw.HistoricalPrivateEducation.Provisions001To045
