import QuebecLaw.StateDomainLands.Provisions001To026

namespace QuebecLaw.StateDomainLands.Provisions001To026

example : StateLandsPublicBody False False True := by
  simp [StateLandsPublicBody]

example : ¬ StateLandRightExpropriationAuthorized True True False True := by
  simp [StateLandRightExpropriationAuthorized]

example : StateLandSurveyRequirementsSatisfied True True False True := by
  simp [StateLandSurveyRequirementsSatisfied]

example : ¬ StateLandSurveyRequirementsSatisfied True False False True := by
  simp [StateLandSurveyRequirementsSatisfied]

example : StateLandCadastralPermitRefusalGroundBarred True True False True := by
  simp [StateLandCadastralPermitRefusalGroundBarred]

example : ¬ StateLandCadastralPermitRefusalGroundBarred True False False True := by
  simp [StateLandCadastralPermitRefusalGroundBarred]

end QuebecLaw.StateDomainLands.Provisions001To026
