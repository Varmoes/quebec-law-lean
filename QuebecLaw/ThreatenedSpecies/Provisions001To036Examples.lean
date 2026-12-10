import QuebecLaw.ThreatenedSpecies.Provisions001To036

namespace QuebecLaw.ThreatenedSpecies.Provisions001To036

example : threatenedSpeciesActScope True False True := by simp [threatenedSpeciesActScope]

example : ¬ threatenedSpeciesActScope False True False := by simp [threatenedSpeciesActScope]

example : plantHabitatChartCommencementTiming 15 none := by
  simp [plantHabitatChartCommencementTiming]

example : ¬ plantHabitatChartCommencementTiming 14 (some 14) := by
  simp [plantHabitatChartCommencementTiming]

example : ¬ protectedPlantConductProhibited True False False False True False := by
  simp [protectedPlantConductProhibited]

example : protectedPlantHabitatConductProhibited True False False False False False := by
  simp [protectedPlantHabitatConductProhibited]

example : ¬ ministerialAuthorizationConclusionsGate True True False True := by
  simp [ministerialAuthorizationConclusionsGate]

example : adverseAuthorizationProcedureGate True 10 := by
  simp [adverseAuthorizationProcedureGate]

example : ¬ municipalDelegationTakesEffect True True 20200101 20200102 := by
  simp [municipalDelegationTakesEffect]

end QuebecLaw.ThreatenedSpecies.Provisions001To036
