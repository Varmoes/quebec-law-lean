import QuebecLaw.TrustCompanies.AuthorizationReviewAndRevocation

namespace QuebecLaw.TrustCompanies.AuthorizationReviewAndRevocation

example : AssetVariationDeemedNotSignificant 100 5 := by
  simp [AssetVariationDeemedNotSignificant]

example : ¬ AssetVariationDeemedNotSignificant 100 6 := by
  simp [AssetVariationDeemedNotSignificant]

example : ¬ OperationNoticePublicationRequired True True := by
  simp [OperationNoticePublicationRequired]

example : ¬ VoluntaryRevocationContractGateSatisfied True False False := by
  simp [VoluntaryRevocationContractGateSatisfied]

end QuebecLaw.TrustCompanies.AuthorizationReviewAndRevocation
