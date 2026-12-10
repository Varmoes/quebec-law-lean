import QuebecLaw.PrivacyRegulations.AnonymizationProcess

namespace QuebecLaw.PrivacyRegulations.AnonymizationProcess

example : assessmentOutcomeCompliant True True ⟨True, True, True, True, True⟩ := by
  simp [assessmentOutcomeCompliant, RiskAssessmentFactors.considered]

example : ¬ initialAssessmentCompliant True True False ⟨True, True, True, True, True⟩ := by
  simp [initialAssessmentCompliant, assessmentOutcomeCompliant]

example : ¬ remainsAnonymizedAfterReassessment False := by
  simp [remainsAnonymizedAfterReassessment]

example : provisionInForceUnderOriginalText .section7 20240530 := by
  simp [provisionInForceUnderOriginalText, commencementDate]

example : ¬ provisionInForceUnderOriginalText .section9 20241231 := by
  simp [provisionInForceUnderOriginalText, commencementDate]

example : ¬ registerDutyCompliant 20250101 True ⟨True, True, True, True, True, False⟩ := by
  simp [registerDutyCompliant, provisionInForceUnderOriginalText, commencementDate,
    registerEntryCompliant]

end QuebecLaw.PrivacyRegulations.AnonymizationProcess
