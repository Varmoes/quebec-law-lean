import QuebecLaw.HeavyVehicles.Provisions001To066

namespace QuebecLaw.HeavyVehicles.Provisions001To066

example : ¬ quebecRegisteredVehicleOperationGate True True True False := by
  simp [quebecRegisteredVehicleOperationGate]
example : ¬ intermediaryServiceListGate 19990630 True True := by
  simp [intermediaryServiceListGate]
example : intermediaryServiceListGate 19990701 True True := by simp [intermediaryServiceListGate]
example : ¬ unsatisfactoryRatingGround False False True True False False := by
  simp [unsatisfactoryRatingGround]
example : ¬ ordinaryAdverseDecisionPriorNoticeGate True False True 9 := by
  simp [ordinaryAdverseDecisionPriorNoticeGate]
example : ordinaryAdverseDecisionPriorNoticeGate True True False 0 := by
  simp [ordinaryAdverseDecisionPriorNoticeGate]
example : quebecDocumentOperatorPresumption True True True False := by
  simp [quebecDocumentOperatorPresumption]
example : ¬ quebecDocumentOperatorPresumption True True True True := by
  simp [quebecDocumentOperatorPresumption]
example : commonFineBounds True 2500 := by simp [commonFineBounds]
example : ¬ deferredMunicipalProsecutionGate False True := by simp [deferredMunicipalProsecutionGate]
example : municipalCourtVenueGate True True := by simp [municipalCourtVenueGate]

end QuebecLaw.HeavyVehicles.Provisions001To066
