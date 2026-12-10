import QuebecLaw.AutomobileInsurance.ClaimsAndInsurerObligations

namespace QuebecLaw.AutomobileInsurance.ClaimsAndInsurerObligations

example : statutoryAccidentPrincipalCap 5000000 true := by simp [statutoryAccidentPrincipalCap]

example : ¬ statutoryAccidentPrincipalCap 1000001 false := by simp [statutoryAccidentPrincipalCap]

example : historicalJudgmentApplication 10000 True True True True False := by
  simp [historicalJudgmentApplication]

example : ¬ historicalJudgmentApplication 20000 True True True False True := by
  simp [historicalJudgmentApplication]

example : historicalJudgmentApplication 20001 True True True False True := by
  simp [historicalJudgmentApplication]

example : ¬ ordinaryTransferAndExecution False True := by simp [ordinaryTransferAndExecution]

example : historicalTransferAndExecution True True := by simp [historicalTransferAndExecution]

end QuebecLaw.AutomobileInsurance.ClaimsAndInsurerObligations
