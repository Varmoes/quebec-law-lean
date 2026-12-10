import QuebecLaw.HistoricalTruckTransport.Provisions001To044

namespace QuebecLaw.HistoricalTruckTransport.Provisions001To044

example : truckLeaseWritingAndDurationGate True 19980720 True True 30 := by
  simp [truckLeaseWritingAndDurationGate, historicalScope]

example : ¬ truckLeaseWritingAndDurationGate True 19980720 True True 29 := by
  simp [truckLeaseWritingAndDurationGate, historicalScope]

example : ¬ truckLeaseWritingAndDurationGate True 19980721 True True 30 := by
  simp [truckLeaseWritingAndDurationGate, historicalScope]

example : ¬ licenceIssuanceRequired True 19980720 True True true := by
  simp [licenceIssuanceRequired, historicalScope]

example : ¬ licenceApplicantIneligible False 19980720 True True := by
  simp [licenceApplicantIneligible, historicalScope]

example : temporaryAuthorizationAfterAssetSaleApplicationGate True 19980720 True True 60 := by
  simp [temporaryAuthorizationAfterAssetSaleApplicationGate, historicalScope]

example : ¬ temporaryAuthorizationAfterAssetSaleApplicationGate True 19980720 True True 61 := by
  simp [temporaryAuthorizationAfterAssetSaleApplicationGate, historicalScope]

example : licenseeObservationMinimumWindow True 19980720 10 := by
  simp [licenseeObservationMinimumWindow, historicalScope]

example : ¬ suspensionOrRevocationEffectiveDate True 19980720 19980715 (some 19980714) 19980714 := by
  simp [suspensionOrRevocationEffectiveDate, historicalScope]

end QuebecLaw.HistoricalTruckTransport.Provisions001To044
