import QuebecLaw.NaturalGasStorageAndPipelines.Provisions252To301

namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions252To301

example : deemedInstrument ⟨True⟩ .undergroundReservoirLease True True True .storageLicence := by
  simp [deemedInstrument]

example : ¬ deemedInstrument ⟨True⟩ .undergroundReservoirLease True True False .storageLicence := by
  simp [deemedInstrument]

example : explorationNoticeTimely ⟨True⟩ True True True True True 60 := by
  simp [explorationNoticeTimely]

example : ¬ closureSubmissionTimely ⟨True⟩ True True True True 91 := by
  simp [closureSubmissionTimely]

example : ¬ temporaryLicenceExclusion ⟨True⟩ True False False False True := by
  simp [temporaryLicenceExclusion]

example : ¬ chargedWithAdministration ⟨False⟩ "Economy, Innovation and Energy" := by
  simp [chargedWithAdministration]

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions252To301
