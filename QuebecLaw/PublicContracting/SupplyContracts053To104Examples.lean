import QuebecLaw.PublicContracting.SupplyContracts053To104

namespace QuebecLaw.PublicContracting.SupplyContracts053To104

example : ¬ tenderQualityResultsTimely False 15 := by simp [tenderQualityResultsTimely]
example : tenderQualityResultsTimely True 15 := by simp [tenderQualityResultsTimely]
example : ¬ aggregateMaterialDirectAwardAvailable True True 200000 := by
  simp [aggregateMaterialDirectAwardAvailable]
example : ¬ qualificationNoticeMinimum True 24 := by simp [qualificationNoticeMinimum]
example : ¬ priceDocumentAutomaticallyRejected True True True False False False False := by
  simp [priceDocumentAutomaticallyRejected]
example : priceDocumentAutomaticallyRejected True True True True False False False := by
  simp [priceDocumentAutomaticallyRejected]
example : ¬ quebecEquityAttestationRequired True True 100000 100 := by
  simp [quebecEquityAttestationRequired]
example : ¬ publicTenderAmendmentNoticeDue True 1000 100 := by
  simp [publicTenderAmendmentNoticeDue]
example : publicTenderAmendmentNoticeDue True 1000 101 := by
  simp [publicTenderAmendmentNoticeDue]
example : ¬ performanceDeemedSatisfactory True 30 False := by
  simp [performanceDeemedSatisfactory]

end QuebecLaw.PublicContracting.SupplyContracts053To104
