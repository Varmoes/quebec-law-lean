import QuebecLaw.LegalAid.SpecialServicesAndImplementation

namespace QuebecLaw.LegalAid.SpecialServicesAndImplementation

example : ¬ falseStatementFine 799 true := by simp [falseStatementFine]

example : falseStatementFine 800 true := by simp [falseStatementFine]

example : ¬ falseStatementFine 2499 false := by simp [falseStatementFine]

example : falseStatementFine 2500 false := by simp [falseStatementFine]

example : ¬ failureToSupplyFine 5001 true := by simp [failureToSupplyFine]

example : commissionFinancialReport 4 True True := by simp [commissionFinancialReport]

example : ¬ commissionFinancialReport 5 True True := by simp [commissionFinancialReport]

end QuebecLaw.LegalAid.SpecialServicesAndImplementation
