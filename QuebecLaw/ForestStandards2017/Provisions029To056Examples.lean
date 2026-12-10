import QuebecLaw.ForestStandards2017.Provisions029To056

namespace QuebecLaw.ForestStandards2017.Provisions029To056

example : ¬ campVisualOpeningsWithinLimit False 3 := by simp [campVisualOpeningsWithinLimit]
example : campVisualOpeningsWithinLimit True 3 := by simp [campVisualOpeningsWithinLimit]
example : ¬ campVisualOpeningsWithinLimit True 4 := by simp [campVisualOpeningsWithinLimit]
example : ¬ riparianMachineTravelProhibited True True True := by simp [riparianMachineTravelProhibited]
example : ¬ earthDischargeProhibited True True True True False := by simp [earthDischargeProhibited]
example : earthDischargeProhibited True True True True True := by simp [earthDischargeProhibited]
example : rutShareCompliant True 25 100 := by simp [rutShareCompliant]
example : ¬ rutShareCompliant True 26 100 := by simp [rutShareCompliant]
example : ¬ waterfowlFloodplainHarvestException True False 30 100 := by
  simp [waterfowlFloodplainHarvestException]
example : ¬ salmonRiverStripActivityCompliant True True True False := by
  simp [salmonRiverStripActivityCompliant]

end QuebecLaw.ForestStandards2017.Provisions029To056
