import QuebecLaw.EnergyBoard.Provisions231To275

namespace QuebecLaw.EnergyBoard.Provisions231To275

example : firstCommissionerTermDistribution ⟨True⟩ 2 2 3 := by
  simp [firstCommissionerTermDistribution]

example : ¬ publicServiceMobilityEligible ⟨True⟩ True False False := by
  simp [publicServiceMobilityEligible]

example : ¬ legacyInstrumentRetainsEffect ⟨True⟩ True False False True := by
  simp [legacyInstrumentRetainsEffect]

example : namedSupplierDistributionPermitted ⟨True⟩ True True False False False := by
  simp [namedSupplierDistributionPermitted]

example : ¬ namedSupplierDistributionPermitted ⟨True⟩ True False True True False := by
  simp [namedSupplierDistributionPermitted]

example : ¬ ministerResponsibleForAdministration ⟨False⟩ "Economy, Innovation and Energy" := by
  simp [ministerResponsibleForAdministration]

end QuebecLaw.EnergyBoard.Provisions231To275
