import QuebecLaw.CybersecurityAndDigitalMinistry.Provisions020To038

namespace QuebecLaw.CybersecurityAndDigitalMinistry.Provisions020To038

example : registerDataProfilingProhibited ⟨True⟩ True True := by
  simp [registerDataProfilingProhibited]

example : ¬ interoperabilityAgreementConditionsComply ⟨True⟩ True True True False := by
  simp [interoperabilityAgreementConditionsComply]

example : ¬ ministryDocumentSignaturePrerequisiteMet ⟨True⟩ False True False := by
  simp [ministryDocumentSignaturePrerequisiteMet]

example : ¬ expenseDebitedFromFund ⟨True⟩ True True := by
  simp [expenseDebitedFromFund]

example : fundAuditRequired ⟨True⟩ False True := by
  simp [fundAuditRequired]

end QuebecLaw.CybersecurityAndDigitalMinistry.Provisions020To038
