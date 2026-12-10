import QuebecLaw.MentalStateProtection.Provisions001To061

namespace QuebecLaw.MentalStateProtection.Provisions001To061

private def applies : Context := ⟨fun _ => True⟩
private def inapplicable : Context := ⟨fun _ => False⟩

example : requiredExaminationIndependentExaminer applies True False True True False := by
  simp [requiredExaminationIndependentExaminer, applies]

example : ¬ requiredExaminationIndependentExaminer applies True True False False True := by
  simp [requiredExaminationIndependentExaminer, applies]

example : ¬ preventiveConfinementInitialTimeLimit applies True True 73 := by
  simp [preventiveConfinementInitialTimeLimit, applies]

example : releaseRequiredAtPreventiveDeadline applies True False False := by
  simp [releaseRequiredAtPreventiveDeadline, applies]

example : ¬ limitedNonWorkingDayExtensionGate applies True False True True := by
  simp [limitedNonWorkingDayExtensionGate, applies]

example : confinementEndsAutomatically applies False True False False := by
  simp [confinementEndsAutomatically, applies]

example : ¬ temporaryCommunicationRestrictionSafeguards applies
    True True True True True True False := by
  simp [temporaryCommunicationRestrictionSafeguards, applies]

example : ¬ transitionalCommissionRecordConfidentiality applies True 19980401 := by
  simp [transitionalCommissionRecordConfidentiality, applies]

example : ¬ confinementEndsAutomatically inapplicable False False True False := by
  simp [confinementEndsAutomatically, inapplicable]

end QuebecLaw.MentalStateProtection.Provisions001To061
