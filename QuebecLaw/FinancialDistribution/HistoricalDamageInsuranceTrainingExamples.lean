import QuebecLaw.FinancialDistribution.HistoricalDamageInsuranceTraining

namespace QuebecLaw.FinancialDistribution.HistoricalDamageInsuranceTraining

private def exampleScope : ArchivedApplicability :=
  ⟨20130130, by decide, by decide, True, trivial⟩

example : ¬ fullPeriodPDUsSatisfied exampleScope 20 11 3 := by simp [fullPeriodPDUsSatisfied]
example : newlyCertifiedPDURequirement exampleScope 6 false = 6 := by decide
example : carryForwardLimit exampleScope 9 = 5 := by decide
example : attestationDeadline exampleScope 2013 = 20130115 := by decide
example : cureClassCrossReference exampleScope .english = 3 := rfl
example : cureClassCrossReference exampleScope .french = 4 := rfl
example : trainerPDUs exampleScope 4 true true = 0 := by decide
example (scope : ArchivedApplicability) : scope.relevantDate ≠ 20140219 :=
  Nat.ne_of_lt scope.beforeReplacement

end QuebecLaw.FinancialDistribution.HistoricalDamageInsuranceTraining
