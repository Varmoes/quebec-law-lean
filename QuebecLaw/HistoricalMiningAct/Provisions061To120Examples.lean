import QuebecLaw.HistoricalMiningAct.Provisions061To120

namespace QuebecLaw.HistoricalMiningAct.Provisions061To120

example : ¬ developmentLicenceAreaCompliant False True 90 := by simp [developmentLicenceAreaCompliant]
example : ordinaryDevelopmentRentCents True 12 900 := by simp [ordinaryDevelopmentRentCents]
example : ¬ developmentLicenceRenewalTimely True True 11 := by simp [developmentLicenceRenewalTimely]
example : ¬ developmentLicenceCancellationAvailable True False True True 180 := by
  simp [developmentLicenceCancellationAvailable]
example : claimWorkMinimumDollars True true 2 5 75 := by simp [claimWorkMinimumDollars]
example : ¬ claimWorkMinimumDollars True true 2 5 74 := by simp [claimWorkMinimumDollars]
example : ¬ prospectingCostShareCompliant True 26 100 := by simp [prospectingCostShareCompliant]
example : annualMiningLeaseAreaLimit True true 400 := by simp [annualMiningLeaseAreaLimit]
example : miningLeaseExtensionRateCents True True 6 750 := by simp [miningLeaseExtensionRateCents]
example : miningLeaseExtensionRateCents True True 7 1000 := by simp [miningLeaseExtensionRateCents]
example : ¬ miningLeaseDivisionAppliesToConcession True True 99 := by simp [miningLeaseDivisionAppliesToConcession]
example : historicWaterpowerReserved True True 110 := by simp [historicWaterpowerReserved]

end QuebecLaw.HistoricalMiningAct.Provisions061To120
