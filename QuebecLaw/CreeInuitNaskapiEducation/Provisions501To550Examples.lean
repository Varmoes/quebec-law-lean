import QuebecLaw.CreeInuitNaskapiEducation.Provisions501To550

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions501To550

example : ¬ reductionDecisionInForce 29 := by
  unfold reductionDecisionInForce
  decide

example : reductionDecisionInForce 30 := by
  unfold reductionDecisionInForce
  decide

example : ¬ schoolRecoveryAppealThreshold 50000 := by
  unfold schoolRecoveryAppealThreshold
  decide

example : schoolRecoveryAppealThreshold 50001 := by
  unfold schoolRecoveryAppealThreshold
  decide

example : ¬ regionalPublicNotice True False := by
  simp [regionalPublicNotice]

example : ¬ inApplicableEdition False (agriculturalTeachingCommitteeSize 7) := by
  simp [inApplicableEdition]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions501To550
