import QuebecLaw.TaxationAct.Provisions7441To7640

namespace QuebecLaw.TaxationAct.Provisions7441To7640

example : mayPublishRevocationNotice True False True False True :=
  ⟨trivial, Or.inr (Or.inr ⟨trivial, trivial⟩)⟩

example : ¬ mayPublishRevocationNotice True False True True False := by
  simp [mayPublishRevocationNotice]

example : shelterClaimFilingGate True False True False True := by
  simp [shelterClaimFilingGate]

example : ¬ shelterClaimFilingGate True True True False True := by
  simp [shelterClaimFilingGate]

example : discontinuedShelterReturnTimely True 52 60 22 := by
  unfold discontinuedShelterReturnTimely
  decide

example : ¬ discontinuedShelterReturnTimely True 53 60 22 := by
  unfold discontinuedShelterReturnTimely
  decide

example : specifiedTransactionReturnDeadline True 220 160 20 := by
  unfold specifiedTransactionReturnDeadline
  decide

example : ¬ specifiedTransactionReturnDeadline True 221 160 20 := by
  unfold specifiedTransactionReturnDeadline
  decide

example : uncertainTreatmentPenalty True 51 5000 := by
  unfold uncertainTreatmentPenalty
  decide

example : replacementShareCompletionYearPairs True 2029 2026 := by
  unfold replacementShareCompletionYearPairs
  decide

example : ¬ replacementShareCompletionYearPairs True 2027 2023 := by
  unfold replacementShareCompletionYearPairs
  decide

end QuebecLaw.TaxationAct.Provisions7441To7640
