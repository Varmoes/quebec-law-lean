import QuebecLaw.MunicipalElections.Provisions1081To1093

namespace QuebecLaw.MunicipalElections.Provisions1081To1093

example : ¬ MunicipalElectionPreparatoryActDateGate True 19870623 := by
  simp [MunicipalElectionPreparatoryActDateGate]

example : MunicipalElectionPreparatoryActDateGate True 19870624 := by
  simp [MunicipalElectionPreparatoryActDateGate]

example : ¬ MunicipalLegacyRecountTariffApplies True False False := by
  simp [MunicipalLegacyRecountTariffApplies]

example : MunicipalElectionListedProvisionOverridesAccessActSection9 "659.0.2" := by
  simp [MunicipalElectionListedProvisionOverridesAccessActSection9]

end QuebecLaw.MunicipalElections.Provisions1081To1093
