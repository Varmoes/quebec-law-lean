import QuebecLaw.HistoricalTaxiServices.Provisions001To063

namespace QuebecLaw.HistoricalTaxiServices.Provisions001To063

example : ¬ taxiServiceRequiresOwnerPermit 20201010 True True True := by
  simp [taxiServiceRequiresOwnerPermit, historicalApplicability]
example : ¬ taxiServiceRequiresOwnerPermit 20190901 False True True := by
  simp [taxiServiceRequiresOwnerPermit, historicalApplicability]
example : separatePassengersSharedTripGate 20190901 True True True True True 2 := by
  simp [separatePassengersSharedTripGate, historicalApplicability]
example : ¬ specializedServiceOutOfAreaAuthority 20020629 True True True True := by
  simp [specializedServiceOutOfAreaAuthority, historicalApplicability]
example : specializedServiceOutOfAreaAuthority 20020630 True True True True := by
  simp [specializedServiceOutOfAreaAuthority, historicalApplicability]
example : lateAnnualDutiesReliefGate 20190901 True True True 60 := by
  simp [lateAnnualDutiesReliefGate, historicalApplicability]
example : ¬ lateAnnualDutiesReliefGate 20190901 True True True 61 := by
  simp [lateAnnualDutiesReliefGate, historicalApplicability]
example : ¬ legacyPermitTransferAuthorizationGate 20091115 True True True True True True True 20001115 := by
  simp [legacyPermitTransferAuthorizationGate, historicalApplicability]

end QuebecLaw.HistoricalTaxiServices.Provisions001To063
