import QuebecLaw.HigherEducationMinistry.Provisions001To037

namespace QuebecLaw.HigherEducationMinistry.Provisions001To037

example : ministerialDelegationRecipientEligible ⟨True⟩ False False True True := by
  simp [ministerialDelegationRecipientEligible]

example : ¬ ministerialDelegationRecipientEligible ⟨True⟩ False False True False := by
  simp [ministerialDelegationRecipientEligible]

example : universityFundFinancingFundLoanProhibited ⟨True⟩ True True := by
  simp [universityFundFinancingFundLoanProhibited]

example : ¬ universityFundSurplusTransferComplies ⟨False⟩ True True True := by
  simp [universityFundSurplusTransferComplies]

end QuebecLaw.HigherEducationMinistry.Provisions001To037
