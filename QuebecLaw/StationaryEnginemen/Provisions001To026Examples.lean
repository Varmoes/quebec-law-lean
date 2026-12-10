import QuebecLaw.StationaryEnginemen.Provisions001To026

namespace QuebecLaw.StationaryEnginemen.Provisions001To026

example : ¬ certificateSanctionMayBeMade ⟨True⟩ True True 9 := by
  simp [certificateSanctionMayBeMade]

example : certificateSanctionMayBeMade ⟨True⟩ True True 10 := by
  simp [certificateSanctionMayBeMade]

example : defaultFineWithinBounds ⟨True⟩ True False True 2 2800 := by
  simp [defaultFineWithinBounds, convictionMultiplier, Nat.min_def]

example : ¬ prosecutionWithinLimits ⟨True⟩ True False := by
  simp [prosecutionWithinLimits]

end QuebecLaw.StationaryEnginemen.Provisions001To026
