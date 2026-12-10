import QuebecLaw.ElectionAct1984.Provisions381To475

namespace QuebecLaw.ElectionAct1984.Provisions381To475

example : itemizedInvoiceRequired 5000 := by
  simp [itemizedInvoiceRequired]

example : ¬ itemizedInvoiceRequired 4999 := by
  simp [itemizedInvoiceRequired]

example : generalPartyExpenseCap 400 = 10000 := rfl

example : ¬ agentClaimWindow 61 := by
  simp [agentClaimWindow]

example : candidateVoteShareReimbursementGate 20 100 := by
  simp [candidateVoteShareReimbursementGate]

example : ¬ candidateVoteShareReimbursementGate 19 100 := by
  simp [candidateVoteShareReimbursementGate]

example : ¬ inApplicableEdition False (candidateExpenseReturnTiming 90) := by
  simp [inApplicableEdition]

end QuebecLaw.ElectionAct1984.Provisions381To475
