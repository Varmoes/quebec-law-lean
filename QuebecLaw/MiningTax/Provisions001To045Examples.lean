import QuebecLaw.MiningTax.Provisions001To045

open QuebecLaw.MiningTax.Provisions001To045

example : ¬ fiscalYearComplies True True False 53 := by simp [fiscalYearComplies]
example : deemedRelatedExpense 100 80 = 80 := by decide
example : deemedRelatedProceeds 0 80 = 80 := by decide

example : miningDuties 20140101 80 100 40 = 100 := by decide
example : annualProfit 80 100 = 0 := by decide
example : annualLoss 80 100 = 20 := by decide
example : mineMouthOutputValue 100 94 100 0 = 10 := by decide
example : mineMouthOutputValue 100 89 100 0 = 11 := by decide

example : shortYearDepreciationMaximum 100 73 = 20 := by decide
example : class123DepreciationMaximum false 150 100 1 = 0 := by decide
example : class4DepreciationMaximum true true 100 (1 / 2) = 15 := by decide
example : class4DepreciationMaximum true false 100 1 = 0 := by decide
example : class12Inclusion 100 60 (1 / 4) = 10 := by decide
