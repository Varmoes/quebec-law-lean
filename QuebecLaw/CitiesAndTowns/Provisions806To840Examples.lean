import QuebecLaw.CitiesAndTowns.Provisions806To840

namespace QuebecLaw.CitiesAndTowns.Provisions806To840

example : ¬ OperatingCosts468_6 True True False True := by simp [OperatingCosts468_6]
example : OperatingCosts468_6 False False False True := by simp [OperatingCosts468_6]
example : ¬ OperatingMode468_7 False True True False := by simp [OperatingMode468_7]
example : ¬ GeneralFundReimbursement468_14_1 True True True 11 10 := by
  simp [GeneralFundReimbursement468_14_1]
example : MunicipalApproval468_14_3 False True True True := by simp [MunicipalApproval468_14_3]
example : ¬ MunicipalApproval468_14_3 False True False True := by simp [MunicipalApproval468_14_3]
example : ¬ Quorum468_19 5 10 := by simp [Quorum468_19]
example : ¬ DecisionCarries468_20 4 4 := by simp [DecisionCarries468_20]
example : ¬ MustVote468_21 False False True := by simp [MustVote468_21]
example : ¬ RemoteParticipation468_28_1 True True True False False False False := by
  simp [RemoteParticipation468_28_1]
example : RemoteParticipation468_28_1 True True True False True False False := by
  simp [RemoteParticipation468_28_1]
example : ExtraTerritorialImmovableAcquisition468_32 True True True 50 := by
  simp [ExtraTerritorialImmovableAcquisition468_32]

end QuebecLaw.CitiesAndTowns.Provisions806To840
