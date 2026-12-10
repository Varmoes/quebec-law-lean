import QuebecLaw.MontrealCharter.Provisions301To349

namespace QuebecLaw.MontrealCharter.Provisions301To349

example : ¬ transitionCommitteeDecisionProcedureComplies 8 4 True := by
  simp [transitionCommitteeDecisionProcedureComplies]

example : transitionCommitteeDecisionProcedureComplies 8 5 True := by
  simp [transitionCommitteeDecisionProcedureComplies]

example : ¬ transitionFinancialCommitmentAuthorizationRequired True True False := by
  simp [transitionFinancialCommitmentAuthorizationRequired]

example : montrealFirstElectionPollingDate = 20011104 := by decide

example : ¬ firstMontrealBudgetTransmissionTimely 31 True True := by
  simp [firstMontrealBudgetTransmissionTimely]

example : ¬ wasteBoardActContinues True False True := by
  simp [wasteBoardActContinues]

end QuebecLaw.MontrealCharter.Provisions301To349
