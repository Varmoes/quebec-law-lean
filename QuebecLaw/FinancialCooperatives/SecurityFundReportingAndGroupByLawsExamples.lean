import QuebecLaw.FinancialCooperatives.SecurityFundReportingAndGroupByLaws

open QuebecLaw.FinancialCooperatives.SecurityFundReportingAndGroupByLaws

example : ¬ statementOfOperationsSignaturesComply 1 := by
  simp [statementOfOperationsSignaturesComply]

example : statementOfOperationsSignaturesComply 2 := by
  simp [statementOfOperationsSignaturesComply]

example : ¬ inspectorAccessWithinScope True True True True False := by
  simp [inspectorAccessWithinScope]

example : ¬ groupByLawEffective True True False := by
  simp [groupByLawEffective]

example : ¬ cooperativeByLawWithinGroupAuthority True True True := by
  simp [cooperativeByLawWithinGroupAuthority]
