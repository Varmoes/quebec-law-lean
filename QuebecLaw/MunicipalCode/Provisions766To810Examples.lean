import QuebecLaw.MunicipalCode.Provisions766To810

namespace QuebecLaw.MunicipalCode.Provisions766To810

example : WorkingFundAmount614_7 False 20 100 := by simp [WorkingFundAmount614_7]
example : ¬ WorkingFundAmount614_7 False 21 100 := by simp [WorkingFundAmount614_7]
example : WorkingFundAmount614_7 True 21 100 := by simp [WorkingFundAmount614_7]
example : ¬ CapitalLoanShares614_11 True True True 11 := by simp [CapitalLoanShares614_11]
example : ¬ CapitalLoanMunicipalApproval614_13 False True False True := by
  simp [CapitalLoanMunicipalApproval614_13]
example : ¬ DissolutionApplication618 True True 29 := by simp [DissolutionApplication618]
example : ¬ WorkingFundBorrowing614_9 True .pendingRevenue 2 := by
  simp [WorkingFundBorrowing614_9, WorkingFundLoanMaximum614_9]
example : BoardToBoardAgreement621_1 True 5 7 5 := by
  unfold BoardToBoardAgreement621_1
  simp
example : ¬ MediationCopies624_2 True True False := by simp [MediationCopies624_2]

end QuebecLaw.MunicipalCode.Provisions766To810
