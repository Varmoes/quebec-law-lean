import QuebecLaw.FinancialCooperatives.PenaltyRecoveryAndProsecution

namespace QuebecLaw.FinancialCooperatives.PenaltyRecoveryAndProsecution

example : ¬ mayIssueRecoveryCertificate .finalTribunalConfirmation 29 True True False := by
  simp [mayIssueRecoveryCertificate]
example : ¬ falseCapacityOffence False True := by simp [falseCapacityOffence]
example : ¬ authorityOrderBreachOffence 570 True True := by
  simp [authorityOrderBreachOffence, coveredOrderSections]
example : directorOrOfficerFineBounds (2000, 150000) = (4000, 300000) := by decide
example : repeatFineBounds (5000, 1500000) true = (15000, 4500000) := by decide
example : ¬ repeatPenaltyMayApply True True 2500 3000 := by simp [repeatPenaltyMayApply]
example : ¬ specialProsecutionTimingSatisfied True True False := by
  simp [specialProsecutionTimingSatisfied]
example : ¬ certificateConclusiveForOpeningDate True True := by
  simp [certificateConclusiveForOpeningDate]

end QuebecLaw.FinancialCooperatives.PenaltyRecoveryAndProsecution
