import QuebecLaw.HealthSystemGovernance.TransitionRegulation

namespace QuebecLaw.HealthSystemGovernance.TransitionRegulation

example : commissionerTermWithinLimit 5 ∧ ¬ commissionerTermWithinLimit 6 := by
  unfold commissionerTermWithinLimit
  decide

example : ¬ mayProvideForEarlyAssumptionOfOffice True False := by
  simp [mayProvideForEarlyAssumptionOfOffice]

example : executiveContinuesInOffice True True True False := by
  simp [executiveContinuesInOffice]

example : ¬ executiveContinuesInOffice True True True True := by
  simp [executiveContinuesInOffice]

example : ¬ executivePreservesPriorTerms True True True := by
  simp [executivePreservesPriorTerms]

example : priorTermsReference true = .regulationSection3p2 := rfl

example : priorTermsReference false = .actSection1503p2 := rfl

end QuebecLaw.HealthSystemGovernance.TransitionRegulation
