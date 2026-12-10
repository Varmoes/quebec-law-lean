import QuebecLaw.SustainableForestDevelopment.HistoricalForestProtection

namespace QuebecLaw.SustainableForestDevelopment.HistoricalForestProtection

example : section184RefundRate True True 20070401 100 := by
  simp [section184RefundRate, archivedRefundRatePercent]

example : section200RefundRate True True 20110331 100 := by
  simp [section200RefundRate, archivedRefundRatePercent]

example : section200RefundRate True True 20110401 50 := by
  simp [section200RefundRate, archivedRefundRatePercent]

example : ¬ section184RefundRate False True 20110401 50 := by simp [section184RefundRate]

example : ¬ forestFirePermitAvailable True True True True True False := by
  simp [forestFirePermitAvailable]

example : ¬ wasteSiteProtectionCompliant True True True True True False := by
  simp [wasteSiteProtectionCompliant]

example : ¬ machineryInspectionRequired False True True := by simp [machineryInspectionRequired]

example : ¬ protectionPlanCompliant True True True False True True True True := by
  simp [protectionPlanCompliant]

end QuebecLaw.SustainableForestDevelopment.HistoricalForestProtection
