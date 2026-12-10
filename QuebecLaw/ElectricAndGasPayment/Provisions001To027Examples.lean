import QuebecLaw.ElectricAndGasPayment.Provisions001To027

namespace QuebecLaw.ElectricAndGasPayment.Provisions001To027

example : ¬ supplierMayApplyForAssignment ⟨True⟩ True True True 45 := by
  simp [supplierMayApplyForAssignment]

example : supplierMayApplyForAssignment ⟨True⟩ True True True 46 := by
  simp [supplierMayApplyForAssignment]

example : assignmentPercentageWithinBounds ⟨True⟩ true 10 := by
  simp [assignmentPercentageWithinBounds]

example : ¬ assignmentTerminates ⟨True⟩ True False := by
  simp [assignmentTerminates]

example : ¬ splitPaymentApplies ⟨False⟩ True True := by
  simp [splitPaymentApplies]

end QuebecLaw.ElectricAndGasPayment.Provisions001To027
