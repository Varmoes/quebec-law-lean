import QuebecLaw.FinancialCooperatives.ReservesAndOfficerDuties

namespace QuebecLaw.FinancialCooperatives.ReservesAndOfficerDuties

example : capitalTopUp 100 20 60 30 = ⟨20, 60, 20, 0⟩ := by decide
example : capitalTopUp 100 20 30 40 = ⟨20, 30, 40, 10⟩ := by decide
example : ¬ managerialPositionCreationWithinFederationLimits True False := by
  simp [managerialPositionCreationWithinFederationLimits]
example : chiefManagerMustWithdraw True False True := by simp [chiefManagerMustWithdraw]
example : ¬ presumedPrudentAndDiligent .retainedAndTrustedExpertWithinExpertise True True False :=
  by simp [presumedPrudentAndDiligent]
example : criminalOrPenalDefenceExpenseCondition False False True := by
  simp [criminalOrPenalDefenceExpenseCondition]
example : ¬ mayExerciseOfficerLiabilityAction .federationAfterCreditUnionInaction True False :=
  by simp [mayExerciseOfficerLiabilityAction]
example : termEndDuringSuspension 20261218 = 20261218 := rfl

end QuebecLaw.FinancialCooperatives.ReservesAndOfficerDuties
