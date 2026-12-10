import QuebecLaw.Derivatives.OriginalCustomerClearingAppendixAndForms

namespace QuebecLaw.Derivatives.OriginalCustomerClearingAppendixAndForms

example : (originalForeignInstruments .clearingIntermediary .unitedStates).contains (.cfr17Part 3) =
    true := by decide
example : (originalForeignInstruments .regulatedClearingAgency .unitedStates).contains (.cfr17Part 3) =
    false := by decide
example : (provisionsRetained .clearingIntermediary .europeanUnion).contains (.subsection 6 3) =
    true := by decide
example : (provisionsRetained .regulatedClearingAgency .europeanUnion).contains (.section 43) =
    true := by decide
example : reportingHeaderSufficient .initial true true 7 = false := by decide
example : reportingHeaderSufficient .amendment true true 11 = false := by decide
example : filerIdentificationSufficient false false true true = true := by decide
example : reportingProvision .regulatedClearingAgency = .section 43 := rfl

private def activity : CollateralActivity := ⟨false, true, false, true, false, false⟩

example : requiredTable activity .directIntermediary .c = some .permittedDepositoriesByLocation :=
  by decide
example : requiredTable activity .directIntermediary .a = none := by decide
example : requiredTable activity .indirectIntermediary .c = none := by decide

end QuebecLaw.Derivatives.OriginalCustomerClearingAppendixAndForms
