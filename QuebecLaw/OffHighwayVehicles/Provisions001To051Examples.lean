import QuebecLaw.OffHighwayVehicles.Provisions001To051

namespace QuebecLaw.OffHighwayVehicles.Provisions001To051

example : ¬ outdoorRecreationalActivityExemptionGate True True False True := by
  simp [outdoorRecreationalActivityExemptionGate]
example : ¬ coveredAreaOperatingEligibility 15 True False True True True := by
  simp [coveredAreaOperatingEligibility]
example : ¬ coveredAreaOperatingEligibility 17 True False True True False := by
  simp [coveredAreaOperatingEligibility]
example : coveredAreaOperatingEligibility 18 True False True True False := by
  simp [coveredAreaOperatingEligibility]
example : ¬ deferredLicenceContestGate False True 30 := by simp [deferredLicenceContestGate]
example : minorOtherAreaEligibility True False True False := by simp [minorOtherAreaEligibility]
example : ¬ operatorRentalMinimumConditions 17 True True := by simp [operatorRentalMinimumConditions]
example : applicableSignalCompliance True True True False := by simp [applicableSignalCompliance]
example : ¬ applicableSignalCompliance True False True False := by simp [applicableSignalCompliance]
example : ¬ passengerCapacityGate True 3 4 (some 2) := by simp [passengerCapacityGate]

end QuebecLaw.OffHighwayVehicles.Provisions001To051
