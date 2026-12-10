import QuebecLaw.FinancialDistribution.RepealSchedules

namespace QuebecLaw.FinancialDistribution.RepealSchedules

example : ¬ originalConsolidationRepeal 583 True True := by
  simp [originalConsolidationRepeal]

example : listedForApril2000 (.wholeSection 157) = true := by decide
example : listedForApril2000 (.wholeSection 158) = false := by decide
example : listedForApril2000 (.wholeSection 274) = false := by decide
example : listedForApril2000 (.paragraph 274 2) = true := by decide
example : listedForApril2000 (.paragraph 274 3) = false := by decide

example : ¬ april2000UpdateRepeal (.wholeSection 12) True False := by
  simp [april2000UpdateRepeal]

example : april2003UpdateRepeal 31 True True := by
  simp [april2003UpdateRepeal]

end QuebecLaw.FinancialDistribution.RepealSchedules
