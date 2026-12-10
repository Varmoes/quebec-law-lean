import QuebecLaw.ThreatenedSpecies.Provisions037To071

namespace QuebecLaw.ThreatenedSpecies.Provisions037To071

example : documentDefaultAdministrativePenaltyMatches false 1000 := by
  simp [documentDefaultAdministrativePenaltyMatches]

example : ¬ ownerPriorNotificationGateSatisfied False False := by
  simp [ownerPriorNotificationGateSatisfied]

example : municipalProsecutionAvailable True True 43 := by
  simp [municipalProsecutionAvailable]

example : dependentCommencementReferenceMatches "56" "171.2" := by
  simp [dependentCommencementReferenceMatches]

end QuebecLaw.ThreatenedSpecies.Provisions037To071
