import QuebecLaw.Insurers.CompensationAndInternalGovernance

open QuebecLaw.Insurers.CompensationAndInternalGovernance

example : ¬ membershipRequired True False True := by
  simp [membershipRequired]

example : boardMeetsMinimum 7 := by
  simp [boardMeetsMinimum]

example : ¬ boardHasNonEmployeeMajority 8 4 := by
  simp [boardHasNonEmployeeMajority]

example : committeeCompositionComplies 3 2 := by
  simp [committeeCompositionComplies]

example : ¬ restrictedContractNeedsBoardApproval False False True := by
  simp [restrictedContractNeedsBoardApproval]

example : ¬ professionalFunctionsProvided True True True True := by
  simp [professionalFunctionsProvided]

example : professionalsQualified True False False True True := by
  simp [professionalsQualified]
