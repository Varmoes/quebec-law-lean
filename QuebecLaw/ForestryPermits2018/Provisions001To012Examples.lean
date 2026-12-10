import QuebecLaw.ForestryPermits2018.Provisions001To012

open QuebecLaw.ForestryPermits2018.Provisions001To012

example : originalEditionApplies True 20180816 := by simp [originalEditionApplies]
example : ¬ originalEditionApplies True 20180815 := by simp [originalEditionApplies]

example : ¬ domesticPermitEligible True True True False := by simp [domesticPermitEligible]
example : domesticPermitEligible True False True True := by simp [domesticPermitEligible]

example : naturalPersonDomesticVolumeWithinLimit True 225 10 := by
  simp [naturalPersonDomesticVolumeWithinLimit]

example : ¬ naturalPersonDomesticVolumeWithinLimit True 226 10 := by
  simp [naturalPersonDomesticVolumeWithinLimit]

example : ¬ priorPermitGroundForDiscretionaryRefusal True True False False True True := by
  simp [priorPermitGroundForDiscretionaryRefusal]

example : priorPermitGroundForDiscretionaryRefusal True True True False True True := by
  simp [priorPermitGroundForDiscretionaryRefusal]

example : ¬ modificationApplicationComplies True True True True True True False := by
  simp [modificationApplicationComplies]
