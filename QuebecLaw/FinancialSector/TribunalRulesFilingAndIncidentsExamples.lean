import QuebecLaw.FinancialSector.TribunalRulesFilingAndIncidents

namespace QuebecLaw.FinancialSector.TribunalRulesFilingAndIncidents

example : periodExpiryDay 100 5 107 true = 107 := by decide
example : deemedFilingDay 100 103 990 = 100 := by decide
example : deemedFilingDay 100 103 991 = 103 := by decide

example : ¬ notificationValid False True True True True True False False := by
  simp [notificationValid]

example : notificationValid True False False False True True False False := by
  simp [notificationValid]

example : ¬ applicationPresentationComplies 1 False False True False False True True := by
  simp [applicationPresentationComplies]

example : ¬ reviewRecordFiledTimely 31 True := by simp [reviewRecordFiledTimely]

example : ¬ counselWithdrawalPermitted True True True False := by
  simp [counselWithdrawalPermitted]

example : amendmentProhibited False True False := by simp [amendmentProhibited]

end QuebecLaw.FinancialSector.TribunalRulesFilingAndIncidents
