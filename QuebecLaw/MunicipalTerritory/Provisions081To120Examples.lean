import QuebecLaw.MunicipalTerritory.Provisions081To120

namespace QuebecLaw.MunicipalTerritory.Provisions081To120

example : ¬ AmalgamationAuthorizationVoteSufficient True 5 10 := by
  simp [AmalgamationAuthorizationVoteSufficient]

example : AmalgamationToponymyApprovalPresumed True False 60 := by
  simp [AmalgamationToponymyApprovalPresumed]

example : ¬ AmalgamationRecommendationAmendmentApprovalsSatisfied True True False := by
  simp [AmalgamationRecommendationAmendmentApprovalsSatisfied]

example : AmalgamationOrderEffectiveDate 20260101 (some 20260201) = 20260201 := rfl

example : ¬ AmalgamationElectionProceedingsBarApplies True True False True := by
  simp [AmalgamationElectionProceedingsBarApplies]

end QuebecLaw.MunicipalTerritory.Provisions081To120
