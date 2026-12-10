import QuebecLaw.MunicipalCode.Provisions1441To1485

namespace QuebecLaw.MunicipalCode.Provisions1441To1485

example : SubsidyLoanLimit1061_1 True True 1100 1000 100 := by simp [SubsidyLoanLimit1061_1]
example : ¬ SubsidyLoanLimit1061_1 True True 1101 1000 101 := by simp [SubsidyLoanLimit1061_1]
example : ¬ LoanReferendumVotes1062 10 0 10 101 := by simp [LoanReferendumVotes1062]
example : ¬ PriorExpenseRepaymentReserve1063_1 True True False 16 100 := by
  simp [PriorExpenseRepaymentReserve1063_1]
example : ¬ FinanceApprovalNotRequired1071_1 False True False 10000000 := by
  simp [FinanceApprovalNotRequired1071_1]
example : ¬ LoanBylawAmendmentWithoutApproval1076 False True True True := by
  simp [LoanBylawAmendmentWithoutApproval1076]
example : SectorApprovalExtension1084_3 True 75 100 := by simp [SectorApprovalExtension1084_3]
example : ¬ SectorReferendumVotes1084_2 30 20 50 100 := by simp [SectorReferendumVotes1084_2]

end QuebecLaw.MunicipalCode.Provisions1441To1485
