import QuebecLaw.ManagementPersonnelPension.Provisions277To368

namespace QuebecLaw.ManagementPersonnelPension.Provisions277To368

example : pensionCommitteeQuorum True True 11 5 5 := by
  unfold pensionCommitteeQuorum
  decide

example : ¬ pensionCommitteeQuorum True True 12 4 7 := by
  unfold pensionCommitteeQuorum
  decide

example : applyForPensionArbitration True True True 90 := by
  unfold applyForPensionArbitration
  decide

example : ¬ applyForPensionArbitration True True True 91 := by
  unfold applyForPensionArbitration
  decide

example : historicalAnnualCompensationTiming True True 2022 2023 := by
  unfold historicalAnnualCompensationTiming
  decide

example : ¬ historicalAnnualCompensationTiming False True 2022 2023 := by
  unfold historicalAnnualCompensationTiming
  decide

example : ¬ historicalAnnualCompensationTiming True True 2022 2024 := by
  unfold historicalAnnualCompensationTiming
  decide

end QuebecLaw.ManagementPersonnelPension.Provisions277To368
