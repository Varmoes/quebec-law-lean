import QuebecLaw.NaturalGasStorageAndPipelines.Provisions052To101

namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions052To101

example : ¬ territoryLicenceCountCompliant False 1 := by simp [territoryLicenceCountCompliant]
example : ¬ auctionAwardBarFromRevocation True True True := by simp [auctionAwardBarFromRevocation]
example : storageTerritoryCompliant True True 2000000 := by simp [storageTerritoryCompliant]
example : ¬ storageTerritoryCompliant True True 1999999 := by simp [storageTerritoryCompliant]
example : ¬ privateStorageAccessPermissionRoute True True False 29 := by
  simp [privateStorageAccessPermissionRoute]
example : municipalStorageWorkNoticeCompliant True True true 7 True True := by
  simp [municipalStorageWorkNoticeCompliant]
example : ¬ municipalStorageWorkNoticeCompliant True True true 7 True False := by
  simp [municipalStorageWorkNoticeCompliant]
example : ¬ municipalStorageWorkNoticeCompliant True True false 7 True True := by
  simp [municipalStorageWorkNoticeCompliant]
example : professionalServicesReimbursement True 110 1000 100 := by
  unfold professionalServicesReimbursement
  decide
example : ¬ wellLocationDeclarationTimely True 31 True := by simp [wellLocationDeclarationTimely]
example : ¬ wellClosureDutySatisfied True True True False := by simp [wellClosureDutySatisfied]

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions052To101
