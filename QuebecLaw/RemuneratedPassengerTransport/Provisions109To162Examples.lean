import QuebecLaw.RemuneratedPassengerTransport.Provisions109To162

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions109To162

example : licenceSuspensionDays 0 = 7 := by decide

example : licenceSuspensionDays 1 = 30 := by decide

example : licenceSuspensionDays 2 = 90 := by decide

example : ¬ automobileAuthorizationAdverseNoticeComplies 14 True := by
  simp [automobileAuthorizationAdverseNoticeComplies]

example : carpoolingDailyLimitComplies true 4 500 100 := by
  simp [carpoolingDailyLimitComplies]

example : ¬ carpoolingDailyLimitComplies false 2 781 0 := by
  simp [carpoolingDailyLimitComplies]

example : lowEmissionFleetMinimumPercent 2035 = 50 := by decide

end QuebecLaw.RemuneratedPassengerTransport.Provisions109To162
