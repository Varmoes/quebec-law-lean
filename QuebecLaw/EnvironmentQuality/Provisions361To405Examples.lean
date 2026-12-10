import QuebecLaw.EnvironmentQuality.Provisions361To405

open QuebecLaw.EnvironmentQuality.Provisions361To405

example : ¬ eliminationSubdivisionApplies True False := by
  simp [eliminationSubdivisionApplies]

example : eliminationSubdivisionApplies True True := by
  simp [eliminationSubdivisionApplies]

example : ¬ tariffPublicationCoreComplies 89 True True := by
  simp [tariffPublicationCoreComplies]

example : tariffApplicationComplies 45 True True True := by
  simp [tariffApplicationComplies]

example : ¬ temporaryPriceMayBeEffective 1 True True True := by
  simp [temporaryPriceMayBeEffective]
