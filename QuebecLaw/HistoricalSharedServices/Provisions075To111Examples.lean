import QuebecLaw.HistoricalSharedServices.Provisions075To111

namespace QuebecLaw.HistoricalSharedServices.Provisions075To111

example : sharedServicesCentreSucceedsToCoveredFunctions ⟨True⟩ True False := by
  simp [sharedServicesCentreSucceedsToCoveredFunctions]

example : ¬ sharedServicesCentreSucceedsToCoveredFunctions ⟨True⟩ True True := by
  simp [sharedServicesCentreSucceedsToCoveredFunctions]

example : airServiceFundSuccessionApplies ⟨True⟩ True True := by
  simp [airServiceFundSuccessionApplies]

example : ¬ airServiceFundSuccessionApplies ⟨True⟩ False True := by
  simp [airServiceFundSuccessionApplies]

example : ¬ staffTransferOccurs ⟨False⟩ True True := by
  simp [staffTransferOccurs]

end QuebecLaw.HistoricalSharedServices.Provisions075To111
