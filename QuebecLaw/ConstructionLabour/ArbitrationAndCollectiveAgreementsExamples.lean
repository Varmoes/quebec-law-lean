import QuebecLaw.ConstructionLabour.ArbitrationAndCollectiveAgreements

namespace QuebecLaw.ConstructionLabour.ArbitrationAndCollectiveAgreements

example : ¬ councilDecisionSupported 2 False := fun vote => vote.2.2
example : ¬ labourCodeReferenceApplies .section78 (.council 3 true) := id
example : strikeRepresentativeness .english 50 100 := by unfold strikeRepresentativeness; decide
example : ¬ strikeRepresentativeness .french 50 100 := by unfold strikeRepresentativeness; decide
example : ¬ sectorActionCommonPrerequisites ⟨True, True, False, True⟩ :=
  fun permitted => permitted.2.2.2 trivial
example : scheduledExpiryYear 2029 := by unfold scheduledExpiryYear; decide
example : ¬ scheduledExpiryYear 2012 := by unfold scheduledExpiryYear; decide
example : operativeAgreementCoversFrom true 10 (some 5) = some 5 := rfl
example : operativeAgreementCoversFrom true 10 none = some 10 := rfl
example : operativeAgreementCoversFrom false 10 (some 5) = none := rfl
example : ¬ committeeAssignmentBindingNow True True True True :=
  fun binding => binding.2.2.2 trivial
example : subcontractWageSolidarity ⟨True, True, True, True, False, True, False⟩ :=
  ⟨trivial, trivial, fun _ => Or.inr (Or.inl trivial)⟩
example : ¬ subcontractWageSolidarity ⟨True, True, True, True, False, False, False⟩ :=
  fun solidary => (solidary.2.2 ⟨trivial, trivial⟩).elim id fun preserved => preserved.elim id id

end QuebecLaw.ConstructionLabour.ArbitrationAndCollectiveAgreements
