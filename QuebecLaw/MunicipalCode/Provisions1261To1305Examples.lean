import QuebecLaw.MunicipalCode.Provisions1261To1305

namespace QuebecLaw.MunicipalCode.Provisions1261To1305

example : ¬ otherMunicipalityCanSueForPerformance True True True 14 := by
  simp [otherMunicipalityCanSueForPerformance]
example : ¬ budgetSittingNoticeCompliant True True True 7 := by
  simp [budgetSittingNoticeCompliant]
example : ¬ supplementaryBudgetSpecialTaxCompliant True True True 29 := by
  simp [supplementaryBudgetSpecialTaxCompliant]
example : municipalCoownershipDirectorRequired 1 3 := by simp [municipalCoownershipDirectorRequired]
example : ¬ municipalCoownershipBudgetApprovalRequired 1 3 := by
  simp [municipalCoownershipBudgetApprovalRequired]
example : ¬ sectorCapitalReimbursementBylawCompliant True True True False 11 10 := by
  simp [sectorCapitalReimbursementBylawCompliant]
example : ¬ regionalReimbursementDecisionApproved True 3 5 50 100 := by
  simp [regionalReimbursementDecisionApproved]
example : regionalReimbursementDecisionApproved True 3 5 51 100 := by
  simp [regionalReimbursementDecisionApproved]
example : ¬ delegatedExpenditureAuthorizationEffective True True True True True False := by
  simp [delegatedExpenditureAuthorizationEffective]
example : ¬ externalAuditorAppointmentCompliant True True True True 5 9999 := by
  simp [externalAuditorAppointmentCompliant]
example : overlappingAuditAssignee false true = .commission := rfl
example : commissionAuditTransferFirstFiscalYear 2026 false = 2028 := rfl
example : commissionAuditTransferFirstFiscalYear 2026 true = 2027 := rfl

end QuebecLaw.MunicipalCode.Provisions1261To1305
