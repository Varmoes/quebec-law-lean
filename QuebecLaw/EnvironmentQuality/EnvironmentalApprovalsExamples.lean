import QuebecLaw.EnvironmentQuality.EnvironmentalApprovals

open QuebecLaw.EnvironmentQuality.EnvironmentalApprovals

example : procedureTerminatesForInactivity 365 False := by
  simp [procedureTerminatesForInactivity]

example : ¬ procedureTerminatesForInactivity 365 True := by
  simp [procedureTerminatesForInactivity]

example : projectChangeNeedsAmendment False False True False := by
  simp [projectChangeNeedsAmendment]

example : ¬ approvalObservationWindow 31 15 := by
  simp [approvalObservationWindow]

example : ¬ firstRenewalConsultationComplies 29 True True True := by
  simp [firstRenewalConsultationComplies]

example : ¬ cessationOrderCanTakeEffect True True True := by
  simp [cessationOrderCanTakeEffect]
