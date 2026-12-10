import QuebecLaw.MiningAct.Provisions088To174

namespace QuebecLaw.MiningAct.Provisions088To174

example : ¬ explorationAuthorizationTermYears False 3 := by simp [explorationAuthorizationTermYears]
example : renewalShortfallPaymentOption True True 90 100 20 := by
  simp [renewalShortfallPaymentOption]
example : ¬ renewalShortfallPaymentOption True True 89 100 22 := by
  simp [renewalShortfallPaymentOption]
example : ¬ sameRightExcessCreditTermEligible True True True 7 := by
  simp [sameRightExcessCreditTermEligible]
example : ¬ firstTermTransferCompliant True True True False := by simp [firstTermTransferCompliant]
example : ¬ monitoringCommitteeEstablishmentCompliant True False True 31 := by
  simp [monitoringCommitteeEstablishmentCompliant]
example : monitoringCommitteeEstablishmentCompliant True True False 31 := by
  simp [monitoringCommitteeEstablishmentCompliant]
example : ¬ miningLeasePerimeterCompliant True True False 101 := by simp [miningLeasePerimeterCompliant]
example : residualExplorationArea True 100 20 80 := by simp [residualExplorationArea]
example : ¬ watercourseReservedFromLease True True 224 := by simp [watercourseReservedFromLease]
example : watercourseReservedFromLease True True 225 := by simp [watercourseReservedFromLease]
example : mineReportFilingRouteCompliant True False 500 True := by simp [mineReportFilingRouteCompliant]

end QuebecLaw.MiningAct.Provisions088To174
