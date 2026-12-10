import QuebecLaw.HighwaySafety.DefenceDriverMemorandum

namespace QuebecLaw.HighwaySafety.DefenceDriverMemorandum

example : ¬ memorandumMayGovern True True False 19880930 := by
  unfold memorandumMayGovern
  decide

example : ¬ memorandumMayGovern True True True 19881001 := by
  unfold memorandumMayGovern
  decide

example : ¬ withdrawalWaitingPeriodMet True 89 := by
  unfold withdrawalWaitingPeriodMet
  decide

example : ¬ coveredQuebecLicence True True False 11000 .class42 := by
  unfold coveredQuebecLicence
  decide

example : ¬ licenceValid False False True := by
  unfold licenceValid
  decide

example : ¬ exchangeToCFE True True True True True True False := by
  unfold exchangeToCFE
  decide

example : ¬ reportAfterDepartureConforms True True True False 30 := by
  unfold reportAfterDepartureConforms
  decide

example : remainingSuspensionDaysOnReturn 110 130 = 20 := rfl
example : remainingSuspensionDaysOnReturn 130 110 = 0 := rfl
example : standardSanctionYears .quebec .thirdOrSubsequent = 3 := rfl
example : standardSanctionYears .canadianForcesEurope .thirdOrSubsequent = 5 := rfl
example : quebecSanctionDuration 30 45 = 45 := rfl

end QuebecLaw.HighwaySafety.DefenceDriverMemorandum
