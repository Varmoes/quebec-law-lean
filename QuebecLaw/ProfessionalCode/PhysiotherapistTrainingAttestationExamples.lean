import QuebecLaw.ProfessionalCode.PhysiotherapistTrainingAttestation

namespace QuebecLaw.ProfessionalCode.PhysiotherapistTrainingAttestation

example : trainingAttestationRequired True True True True False False 102 := by
  simp [trainingAttestationRequired]

example : ¬ trainingAttestationRequired True True True True False False 101 := by
  simp [trainingAttestationRequired]

example : trainingAttestationRequired True False False False True False 0 := by
  simp [trainingAttestationRequired]

example : exemptionNoticeTimely True 60 := by
  simp [exemptionNoticeTimely]

example : ¬ reviewDecisionNoticeComplies True .grantedInPart True False 30 := by
  simp [reviewDecisionNoticeComplies, exemptionNoticeContentsComply]

example : ¬ reviewDecisionNoticeComplies True .grantedInFull True False 31 := by
  simp [reviewDecisionNoticeComplies, exemptionNoticeContentsComply]

example (objectives : AnnexTrainingObjectives) (h : annexTrainingObjectivesMet objectives) :
    objectives.legalCompliance := h.2.1

end QuebecLaw.ProfessionalCode.PhysiotherapistTrainingAttestation
