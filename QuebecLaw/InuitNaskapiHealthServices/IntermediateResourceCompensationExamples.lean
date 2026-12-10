import QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceCompensation

namespace QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceCompensation

example : dailyPersonalExpenseAllowanceCents 3 = 1500 := rfl
example : archivedAnnualSchoolAllowanceCents .secondary = 30056 := rfl
example : ¬ otherSchoolSuppliesReimbursable True True False True := by
  simp [otherSchoolSuppliesReimbursable]
example : roundedIndexedAmountCents 104 = some 10 := rfl
example : roundedIndexedAmountCents 105 = none := rfl
example : roundedIndexedAmountCents 106 = some 11 := rfl

end QuebecLaw.InuitNaskapiHealthServices.IntermediateResourceCompensation
