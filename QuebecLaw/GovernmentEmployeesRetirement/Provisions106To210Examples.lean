import QuebecLaw.GovernmentEmployeesRetirement.Provisions106To210

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions106To210

private def verified : Applicability := ⟨True, True⟩
private def notVerified : Applicability := ⟨False, True⟩

example : enhancedSpouseElection verified 10000 9800 5880 True := by
  simp [enhancedSpouseElection, Applicability.verified, verified]
example : ¬ enhancedSpouseElection notVerified 10000 9800 5880 True := by
  simp [enhancedSpouseElection, Applicability.verified, notVerified]
example : specialPensionerDeathRoute verified 30 True True False := by
  simp [specialPensionerDeathRoute, Applicability.verified, verified]
example : ¬ specialPensionerDeathRoute verified 31 True True False := by
  simp [specialPensionerDeathRoute, Applicability.verified, verified]
example : longerServiceDeathAmount verified 24 8000 9000 9000 True := by
  simp [longerServiceDeathAmount, Applicability.verified, verified, Nat.max_def]
example : ¬ refundPaymentDelay verified 210 True False := by
  simp [refundPaymentDelay, Applicability.verified, verified]
example : refundPaymentDelay verified 210 True True := by
  simp [refundPaymentDelay, Applicability.verified, verified]
example : temporaryPerYearAddition verified 64 2 46000 := by
  simp [temporaryPerYearAddition, Applicability.verified, verified]
example : ¬ temporaryPerYearAddition verified 65 2 46000 := by
  simp [temporaryPerYearAddition, Applicability.verified, verified]
example : surplusIndexationGate verified 30 100 10 True True True := by
  simp [surplusIndexationGate, Applicability.verified, verified]
example : ¬ surplusIndexationGate verified 20 100 0 True True True := by
  simp [surplusIndexationGate, Applicability.verified, verified]

end QuebecLaw.GovernmentEmployeesRetirement.Provisions106To210
