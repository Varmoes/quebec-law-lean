import QuebecLaw.CivilServiceSuperannuation.Provisions185To274

namespace QuebecLaw.CivilServiceSuperannuation.Provisions185To274

private def applicable : Applicability := ⟨True⟩

example : governmentTransferContinuesOfficerStatus applicable 8 True True := by
  simp [governmentTransferContinuesOfficerStatus, applicable]

example : ¬ maternityLeaveCreditCap applicable true True 91 := by
  simp [maternityLeaveCreditCap, applicable]

example : phasedRetirementOrdinaryAgreement applicable True True True True 5 40 := by
  simp [phasedRetirementOrdinaryAgreement, applicable]

example : ¬ phasedRetirementOrdinaryAgreement applicable True True True True 5 39 := by
  simp [phasedRetirementOrdinaryAgreement, applicable]

example : ¬ supplementedPensionCeiling applicable 6000 1001 10000 := by
  simp [supplementedPensionCeiling, applicable]

example : temporaryRetirementMonthlyReduction applicable True 4 100 := by
  simp [temporaryRetirementMonthlyReduction, applicable]

example : scheduleVIAdditionalPensionBase applicable 5000 200000 10000 := by
  simp [scheduleVIAdditionalPensionBase, applicable]

example : ¬ deFactoSpousePartitionAgreement applicable True True False 12 51 := by
  simp [deFactoSpousePartitionAgreement, applicable]

example : phasedRetirementRegulationCommencement applicable True True 19900701 := by
  simp [phasedRetirementRegulationCommencement, applicable]

example : ¬ phasedRetirementRegulationCommencement applicable True True 19900630 := by
  simp [phasedRetirementRegulationCommencement, applicable]

example : pensionPaymentWithoutApplication applicable True true False True := by
  simp [pensionPaymentWithoutApplication, applicable]

example : ¬ planMoneyProtection ⟨False⟩ True := by
  simp [planMoneyProtection]

end QuebecLaw.CivilServiceSuperannuation.Provisions185To274
