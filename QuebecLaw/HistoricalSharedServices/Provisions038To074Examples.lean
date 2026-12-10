import QuebecLaw.HistoricalSharedServices.Provisions038To074

namespace QuebecLaw.HistoricalSharedServices.Provisions038To074

example : ¬ treasuryBoardDirectiveBindingOnCentre True True False := by
  simp [treasuryBoardDirectiveBindingOnCentre]

example : treasuryBoardDirectiveTabledTimely True True 15 := by
  simp [treasuryBoardDirectiveTabledTimely]

example : ¬ treasuryBoardDirectiveTabledTimely True True 16 := by
  simp [treasuryBoardDirectiveTabledTimely]

example : ¬ statutorilyRequiredPublicationUsesGazette True True True := by
  simp [statutorilyRequiredPublicationUsesGazette]

example : ¬ centreRetainsSurplus True True True := by
  simp [centreRetainsSurplus]

example : centreFiscalYearEnds True 3 31 := by
  simp [centreFiscalYearEnds]

example : ¬ centreFinancialStatementsTabledTimely True True 31 := by
  simp [centreFinancialStatementsTabledTimely]

example : ¬ centreAnnualManagementReportContentsSatisfied False True True := by
  simp [centreAnnualManagementReportContentsSatisfied]

end QuebecLaw.HistoricalSharedServices.Provisions038To074
