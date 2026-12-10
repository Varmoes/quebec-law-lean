import QuebecLaw.PrescriptionDrugInsurance.Provisions131To187

namespace QuebecLaw.PrescriptionDrugInsurance.Provisions131To187

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : pharmacistChoiceRestrictionFine applies True True 10000 := by
  simp [pharmacistChoiceRestrictionFine, applies]

example : ¬ pharmacistChoiceRestrictionFine applies True True 9999 := by
  simp [pharmacistChoiceRestrictionFine, applies]

example : ¬ sameFactsOffenceServiceBarsPenaltyNotification applies True True False True := by
  simp [sameFactsOffenceServiceBarsPenaltyNotification, applies]

example : ¬ penalProceedingsDoubleTimeLimit applies True 1 10 21 20 30 := by
  simp [penalProceedingsDoubleTimeLimit, applies]

example : ¬ penalProceedingsDoubleTimeLimit applies True 1 10 21 30 20 := by
  simp [penalProceedingsDoubleTimeLimit, applies]

example : subsequentOffenceFineRangeDoubled applies True 100 1000 200 2000 := by
  simp [subsequentOffenceFineRangeDoubled, applies]

example : ¬ earlyRegulationDraftPublicationException applies True True 19970101 := by
  simp [earlyRegulationDraftPublicationException, applies]

example : oldTaxInstalmentDeemedCommencement applies True 1026 1997 19950101 := by
  simp [oldTaxInstalmentDeemedCommencement, applies]

example : ¬ oldTaxInstalmentDeemedCommencement inapplicable True 1026 1997 19950101 := by
  simp [oldTaxInstalmentDeemedCommencement, inapplicable]

end QuebecLaw.PrescriptionDrugInsurance.Provisions131To187
