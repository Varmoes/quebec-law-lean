import QuebecLaw.MunicipalAgglomerations.Provisions056To110

namespace QuebecLaw.MunicipalAgglomerations.Provisions056To110

example : representationVoteShareSatisfied 2 8 100 400 := by
  simp [representationVoteShareSatisfied]

example : ¬ representationVoteShareSatisfied 0 0 0 0 := by
  simp [representationVoteShareSatisfied]

example : ¬ existingBodyPowerNotConferred True False True False := by
  simp [existingBodyPowerNotConferred]

example : agglomerationEquilibrationRequired 5000 := by
  simp [agglomerationEquilibrationRequired]

example : ¬ agglomerationRollSynchronizationSatisfied True True False := by
  simp [agglomerationRollSynchronizationSatisfied]

example : ¬ planningContributionMayApply True True True False := by
  simp [planningContributionMayApply]

example : ¬ agglomerationPermitRequirementEffective True True True True True := by
  simp [agglomerationPermitRequirementEffective]

end QuebecLaw.MunicipalAgglomerations.Provisions056To110
