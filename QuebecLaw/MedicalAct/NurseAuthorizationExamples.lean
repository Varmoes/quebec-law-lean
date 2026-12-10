import QuebecLaw.MedicalAct.NurseAuthorization

namespace QuebecLaw.MedicalAct.NurseAuthorization

example : ¬ section3Duties True False True True False := by
  simp [section3Duties]

example : transitionalAttestationTimely True True 20180711 := by
  simp [transitionalAttestationTimely]

example : ¬ transitionalAttestationTimely True True 20180712 := by
  simp [transitionalAttestationTimely]

example : scheduleOneTrainingQualifies True True True False True := by
  simp [scheduleOneTrainingQualifies]

example : ¬ scheduleOneTrainingQualifies True False True True False := by
  simp [scheduleOneTrainingQualifies]

example : section2Continuation True True ⟨True, True, True, False, True, True⟩ := by
  simp [section2Continuation, collectivePrescriptionTransitionEvidence]

example : ¬ section2Continuation True True ⟨True, True, True, False, False, True⟩ := by
  simp [section2Continuation, collectivePrescriptionTransitionEvidence]

end QuebecLaw.MedicalAct.NurseAuthorization
