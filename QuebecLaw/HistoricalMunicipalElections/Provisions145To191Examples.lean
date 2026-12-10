import QuebecLaw.HistoricalMunicipalElections.Provisions145To191

namespace QuebecLaw.HistoricalMunicipalElections.Provisions145To191

example : itemizedElectionInvoice True False 3499 := by
  simp [itemizedElectionInvoice]

example : ¬ itemizedElectionInvoice True False 3500 := by
  simp [itemizedElectionInvoice]

example : mayorElectionExpenseCeiling True 20001 1115060 := by
  unfold mayorElectionExpenseCeiling
  decide

example : ¬ mayorElectionExpenseCeiling True 20001 1115061 := by
  unfold mayorElectionExpenseCeiling
  decide

example : independentExpenseReimbursementEligibility True False 20 100 500 500 := by
  simp [independentExpenseReimbursementEligibility]

example : ¬ independentExpenseReimbursementEligibility True False 20 100 501 500 := by
  simp [independentExpenseReimbursementEligibility]

example : ¬ municipalElection1980Scope True 19999 := by
  simp [municipalElection1980Scope]

example : municipalElection1981Scope True False True True 19999 := by
  simp [municipalElection1981Scope]

example : ¬ municipalElection1981Scope False True True True 30000 := by
  simp [municipalElection1981Scope]

end QuebecLaw.HistoricalMunicipalElections.Provisions145To191
