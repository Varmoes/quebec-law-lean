import QuebecLaw.HistoricalMiningTowns.Provisions001To016

namespace QuebecLaw.HistoricalMiningTowns.Provisions001To016

example : ¬ miningTownAreaWithinCap ⟨True, 19881231, False⟩ 66 := by
  simp [miningTownAreaWithinCap, HistoricalContext.applies]

example : ¬ directorDismissalResolutionGate ⟨True, 19881231, False⟩ True True False := by
  simp [directorDismissalResolutionGate, HistoricalContext.applies]

end QuebecLaw.HistoricalMiningTowns.Provisions001To016
