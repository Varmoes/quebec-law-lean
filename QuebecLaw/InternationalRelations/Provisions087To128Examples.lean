import QuebecLaw.InternationalRelations.Provisions087To128

namespace QuebecLaw.InternationalRelations.Provisions087To128

example : ¬ governmentPhraseDeletionApplies ⟨True⟩ True False True := by
  simp [governmentPhraseDeletionApplies]

example : foreignPostingContractDeemedTransferred ⟨True⟩ True True True False False := by
  simp [foreignPostingContractDeemedTransferred]

example : ¬ foreignPostingContractDeemedTransferred ⟨True⟩ True True False True False := by
  simp [foreignPostingContractDeemedTransferred]

example : ¬ priorAgreementDeemedUnderAct ⟨True⟩ True False := by
  simp [priorAgreementDeemedUnderAct]

example : ¬ predecessorOrdersDeemedUnderSuccessorProvisions ⟨False⟩ True True := by
  simp [predecessorOrdersDeemedUnderSuccessorProvisions]

end QuebecLaw.InternationalRelations.Provisions087To128
