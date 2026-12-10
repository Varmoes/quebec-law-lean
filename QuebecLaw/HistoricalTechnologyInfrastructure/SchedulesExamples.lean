import QuebecLaw.HistoricalTechnologyInfrastructure.Schedules

namespace QuebecLaw.HistoricalTechnologyInfrastructure.Schedules

example : (archivedFundEstimates .french).investments = .amount 75000 := rfl

example : (archivedFundEstimates .english).balanceOfLoansOrAdvances = .amount 75000 := rfl

example : (archivedFundEstimates .french).fiscalYearSurplusOrDeficit ≠
    (archivedFundEstimates .english).fiscalYearSurplusOrDeficit := by decide

example : approvedHistoricalFundEstimates .french (archivedFundEstimates .french) 2020 2021 True :=
  ⟨True.intro, rfl, rfl, rfl⟩

example : ¬ approvedHistoricalFundEstimates .french (archivedFundEstimates .english) 2020 2021
    True :=
  fun h => (by decide : archivedFundEstimates .english ≠ archivedFundEstimates .french) h.2.2.2

example : ¬ approvedHistoricalFundEstimates .english (archivedFundEstimates .english) 2020 2021
    False :=
  fun h => h.1

end QuebecLaw.HistoricalTechnologyInfrastructure.Schedules
