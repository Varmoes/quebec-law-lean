import QuebecLaw.TaxationAct.Provisions8041To8290

namespace QuebecLaw.TaxationAct.Provisions8041To8290

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : classACFailedWithholdingPayment applies True 75 100 25 := by
  simp [classACFailedWithholdingPayment, applies]

example : ¬ classACShortHoldingRecapture applies True True True True := by
  simp [classACShortHoldingRecapture, applies]

example : fondactionTaxPaymentDue applies True 100 190 := by
  simp [fondactionTaxPaymentDue, applies]

example : ¬ fondactionTaxPaymentDue applies True 100 191 := by
  simp [fondactionTaxPaymentDue, applies]

example : lateTransferDisclosureSpecialDutyBase applies True True True 300 200 := by
  simp [lateTransferDisclosureSpecialDutyBase, applies]

example : municipalShareOfDisclosureSpecialDuties applies True 200 300 := by
  simp [municipalShareOfDisclosureSpecialDuties, applies]

example : ¬ lateTransferDisclosureSpecialDutyBase inapplicable True True True 300 200 := by
  simp [lateTransferDisclosureSpecialDutyBase, inapplicable]

example : recaptureRate45_3_7 applies True True 40 100 := by
  simp [recaptureRate45_3_7, applies]

end QuebecLaw.TaxationAct.Provisions8041To8290
