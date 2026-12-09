import QuebecLaw.ProfessionalCode.TranslatorClientDuties

namespace QuebecLaw.ProfessionalCode.TranslatorClientDuties

example : preparedOrAssisted False True := by simp [preparedOrAssisted]
example : ¬ practiceConditionsCompatible False True := by simp [practiceConditionsCompatible]
example : ¬ entrustedProperty True True False := by simp [entrustedProperty]
example : ¬ conflictNotification True True False := by simp [conflictNotification]
example : estimatedCosts True False := by simp [estimatedCosts]
example : organizationalInvoice True False True := by simp [organizationalInvoice]
example : ¬ organizationalInvoice True True False := by simp [organizationalInvoice]
example : ¬ arrearsInterest False True := by simp [arrearsInterest]

end QuebecLaw.ProfessionalCode.TranslatorClientDuties
