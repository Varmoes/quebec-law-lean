import QuebecLaw.EnvironmentQuality.IndustrialEstablishmentCompliance

open QuebecLaw.EnvironmentQuality.IndustrialEstablishmentCompliance

example : ¬ coveredEstablishment False True True := by
  simp [coveredEstablishment]

example : snapshotAnnualDutiesDollars 2000000 100 20 = 2003786 := rfl

example : ¬ annualDutyInformationRetentionComplies 4 True True := by
  simp [annualDutyInformationRetentionComplies]

example : ¬ incidentNoticeRequired True False True := by
  simp [incidentNoticeRequired]

example : cessationNoticeComplies 60 True True := by
  simp [cessationNoticeComplies]

example : incidentNoticePenaltyDollars true = 350 := rfl

example : annualDutiesFineDollars false = (7500, 1500000) := rfl
