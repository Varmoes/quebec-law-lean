import QuebecLaw.AutomobileInsurance.CompensationAndDeathBenefits

namespace QuebecLaw.AutomobileInsurance.CompensationAndDeathBenefits

example : ordinaryAgeReductionPercent 63 66 50 := by simp [ordinaryAgeReductionPercent]

example : ¬ ordinaryAgeReductionPercent 64 66 50 := by simp [ordinaryAgeReductionPercent]

example : olderVictimInitialEntitlement 65 180 True False := by
  simp [olderVictimInitialEntitlement]

example : ¬ olderVictimInitialEntitlement 65 181 True False := by
  simp [olderVictimInitialEntitlement]

example : maximumInsurableEarnings 1989 0 0 = some 38000 := rfl

example : maximumInsurableEarnings 1990 1001 1000 = some 38500 := rfl

example : maximumInsurableEarnings 1990 1000 1000 = some 38000 := rfl

example : maximumInsurableEarnings 1990 1000 0 = none := rfl

example : employmentLossContinuationDuration 180 false false = some (.days 30) := rfl

example : employmentLossContinuationDuration 181 false false = some (.days 90) := rfl

end QuebecLaw.AutomobileInsurance.CompensationAndDeathBenefits
