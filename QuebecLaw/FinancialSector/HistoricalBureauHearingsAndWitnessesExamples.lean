import QuebecLaw.FinancialSector.HistoricalBureauHearingsAndWitnesses

namespace QuebecLaw.FinancialSector.HistoricalBureauHearingsAndWitnesses

private def exampleCase : OriginalApplicability where
  proceduralDate := 20041125
  commenced := by decide
  beforeReplacement := by decide
  originalTextIndependentlyVerified := True
  verified := trivial

example : ¬ replacementMayContinue exampleCase True True False := by
  simp [replacementMayContinue]

example : ¬ replacementMayRelyOnPriorEvidence exampleCase True False := by
  simp [replacementMayRelyOnPriorEvidence]

example : mayPostpone exampleCase True False True := by simp [mayPostpone]

example : ¬ mayRestrictPublication exampleCase True False := by simp [mayRestrictPublication]

example : subpoenaServiceTimely exampleCase 10 False False False := by
  simp [subpoenaServiceTimely]

example : ¬ subpoenaServiceTimely exampleCase 9 True True False := by
  simp [subpoenaServiceTimely]

example (caseScope : OriginalApplicability) :
    caseScope.proceduralDate ≠ 20230331 := by
  exact Nat.ne_of_lt caseScope.beforeReplacement

end QuebecLaw.FinancialSector.HistoricalBureauHearingsAndWitnesses
