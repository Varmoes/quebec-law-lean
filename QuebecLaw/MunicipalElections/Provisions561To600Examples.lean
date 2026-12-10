import QuebecLaw.MunicipalElections.Provisions561To600

namespace QuebecLaw.MunicipalElections.Provisions561To600

example : municipalElectionCouncillorExpenseCeilingCents 10 12 = 220320 := rfl

example : MunicipalPartyCandidateExpenseReimbursementVoteGate False 15 100 := by
  simp [MunicipalPartyCandidateExpenseReimbursementVoteGate]

example : ¬ MunicipalPartyAuditRequiredRevenueThreshold 500000 := by
  simp [MunicipalPartyAuditRequiredRevenueThreshold]

example : municipalPartyAuditReimbursementArchivedCap 50000 = none := rfl

example : ¬ MunicipalElectionExpenseReturnDeadlineSatisfied True 91 := by
  simp [MunicipalElectionExpenseReturnDeadlineSatisfied]

end QuebecLaw.MunicipalElections.Provisions561To600
