import QuebecLaw.TaxationAct.Provisions5581To5790

namespace QuebecLaw.TaxationAct.Provisions5581To5790

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : directTechnologyTransferFortyPercentCredit applies True True True 20250325 40 100 := by
  simp [directTechnologyTransferFortyPercentCredit, applies]

example : ¬ directTechnologyTransferFortyPercentCredit applies True True True 20250326 40 100 := by
  simp [directTechnologyTransferFortyPercentCredit, applies]

example : ¬ technologyAssistanceNoLongerExpected applies True True False := by
  simp [technologyAssistanceNoLongerExpected, applies]

example : qualifiedTrainingCertificationDeadline applies True True False True := by
  simp [qualifiedTrainingCertificationDeadline, applies]

example : noninstitutionalWeeklySupervisionHours applies False 5 10 20 5 := by
  simp [noninstitutionalWeeklySupervisionHours, applies, Nat.min_def]

example : ¬ earlierCorporateTrainingRepaymentGate applies True True True True 20140101 := by
  simp [earlierCorporateTrainingRepaymentGate, applies]

example : mixedMultimediaTitleConsiderationLanguageVariants applies True True True False := by
  simp [mixedMultimediaTitleConsiderationLanguageVariants, applies]

example : ¬ mixedMultimediaTitleConsiderationLanguageVariants applies False True True False := by
  simp [mixedMultimediaTitleConsiderationLanguageVariants, applies]

example : ¬ eligibleTitlesNoncurrencyPortionCreditDenied inapplicable True True True False := by
  simp [eligibleTitlesNoncurrencyPortionCreditDenied, inapplicable]

end QuebecLaw.TaxationAct.Provisions5581To5790
