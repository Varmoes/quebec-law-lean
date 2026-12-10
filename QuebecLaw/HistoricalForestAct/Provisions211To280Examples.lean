import QuebecLaw.HistoricalForestAct.Provisions211To280

namespace QuebecLaw.HistoricalForestAct.Provisions211To280

example : ¬ creeQuebecForestryBoardEstablished ⟨False⟩ := by
  simp [creeQuebecForestryBoardEstablished]

example : advanceHarvestAnnualVolumeWithinCap ⟨True⟩ 200 20 := by
  simp [advanceHarvestAnnualVolumeWithinCap]

example : ¬ boardQuorumSatisfied ⟨True⟩ 11 7 2 4 := by
  simp [boardQuorumSatisfied]

example : ¬ internalBylawDualApprovalSatisfied ⟨True⟩ True False := by
  simp [internalBylawDualApprovalSatisfied]

end QuebecLaw.HistoricalForestAct.Provisions211To280
