import QuebecLaw.HydroDomesticAssistance.Provisions001To006

namespace QuebecLaw.HydroDomesticAssistance.Provisions001To006

private def verified : Context := ⟨fun _ => True⟩

example : governmentMayEstablishAssistanceProgram verified True True True := by
  simp [governmentMayEstablishAssistanceProgram, verified]

example : ¬ governmentMayEstablishAssistanceProgram verified True True False := by
  simp [governmentMayEstablishAssistanceProgram]

example : ¬ surplusTransferToGeneralFundRequired verified True True False := by
  simp [surplusTransferToGeneralFundRequired]

example : administratorAssigned verified 2 .finance := by simp [administratorAssigned, verified]
example : administratorAssigned verified 5 .finance := by simp [administratorAssigned, verified]
example : administratorAssigned verified 6 .energy := by simp [administratorAssigned, verified]
example : ¬ administratorAssigned verified 6 .finance := by simp [administratorAssigned]

example : ¬ financeMinisterMayDebitFund ⟨fun _ => False⟩ True True := by
  simp [financeMinisterMayDebitFund]

end QuebecLaw.HydroDomesticAssistance.Provisions001To006
