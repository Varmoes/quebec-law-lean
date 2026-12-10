import QuebecLaw.HistoricalPulpwoodPrice.Provisions001To005

namespace QuebecLaw.HistoricalPulpwoodPrice.Provisions001To005

example : ¬ jointPlanGenerallyExcludesPulpwoodPurchaseRegulation ⟨True⟩ True True := by
  simp [jointPlanGenerallyExcludesPulpwoodPurchaseRegulation]

example : pulpwoodOffenceFineWithinBounds ⟨True⟩ true 500 := by
  simp [pulpwoodOffenceFineWithinBounds]

end QuebecLaw.HistoricalPulpwoodPrice.Provisions001To005
