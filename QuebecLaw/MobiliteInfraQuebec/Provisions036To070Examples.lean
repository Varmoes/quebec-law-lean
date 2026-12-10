import QuebecLaw.MobiliteInfraQuebec.Provisions036To070

namespace QuebecLaw.MobiliteInfraQuebec.Provisions036To070

example : ¬ occupationWithoutMunicipalAgreementMayStart True True 59 60 := by
  simp [occupationWithoutMunicipalAgreementMayStart]
example : municipalWorksInspectionOpportunitySatisfied True True True True 14 := by
  simp [municipalWorksInspectionOpportunitySatisfied]
example : ¬ mobiliLoanRequiresGovernmentAuthorization 100 100 False := by
  simp [mobiliLoanRequiresGovernmentAuthorization]
example : ¬ mobiliPredecessorContinuesExpropriation True True True := by
  simp [mobiliPredecessorContinuesExpropriation]
example : ¬ mobiliBuiltOrAcquiredAssetAlienationRequiresAuthorization True True 25000 := by
  simp [mobiliBuiltOrAcquiredAssetAlienationRequiresAuthorization]
example : mobiliBuiltOrAcquiredAssetAlienationRequiresAuthorization True True 25001 := by
  simp [mobiliBuiltOrAcquiredAssetAlienationRequiresAuthorization]

end QuebecLaw.MobiliteInfraQuebec.Provisions036To070
