import QuebecLaw.EnvironmentQuality.Provisions541To585

open QuebecLaw.EnvironmentQuality.Provisions541To585

example : delegatedOrderWithinPower 90 True True := by
  simp [delegatedOrderWithinPower]

example : ¬ priorOrderNoticeComplies 14 True := by
  simp [priorOrderNoticeComplies]

example : ¬ orderBindsLaterAcquirer True True False := by
  simp [orderBindsLaterAcquirer]

example : administrativeReleasePenaltyDollars false = 10000 := rfl

example : ¬ municipalPenaltyAuthority True True True True True := by
  simp [municipalPenaltyAuthority]

example : corporateMinimumMultiplied 3000 = 30000 := rfl
