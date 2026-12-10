import QuebecLaw.HistoricalPoliticalFinancing.Provisions099To146

namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions099To146

example : itemizedElectionExpenseInvoice True False 2499 := by
  simp [itemizedElectionExpenseInvoice]

example : ¬ itemizedElectionExpenseInvoice True False 2500 := by
  simp [itemizedElectionExpenseInvoice]

example : candidateElectionExpenseLimit True false 1000 20 90000 := by
  simp [candidateElectionExpenseLimit]

example : ¬ candidateElectionExpenseLimit True false 1000 20 90001 := by
  simp [candidateElectionExpenseLimit]

example : candidateExpenseReimbursementEligibility True False False False False 20 100 := by
  simp [candidateExpenseReimbursementEligibility]

example : ¬ candidateExpenseReimbursementEligibility True False False False False 19 100 := by
  simp [candidateExpenseReimbursementEligibility]

example : historicalDeclarationEnumeratedCharterSections True 15 := by
  simp [historicalDeclarationEnumeratedCharterSections]

example : ¬ historicalDeclarationEnumeratedCharterSections True 6 := by
  simp [historicalDeclarationEnumeratedCharterSections]

example : ¬ historicalDeclarationEnumeratedCharterSections False 15 := by
  simp [historicalDeclarationEnumeratedCharterSections]

end QuebecLaw.HistoricalPoliticalFinancing.Provisions099To146
