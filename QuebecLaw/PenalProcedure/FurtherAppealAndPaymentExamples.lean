import QuebecLaw.PenalProcedure.FurtherAppealAndPayment

namespace QuebecLaw.PenalProcedure.FurtherAppealAndPayment

example : ¬ leaveApplicationComplies True True True True False True 31 := by
  simp [leaveApplicationComplies]

example : ¬ executionStayedOnLeaveService True True := by
  simp [executionStayedOnLeaveService]

example : ¬ appealSecurityConditionAvailable True True False True := by
  simp [appealSecurityConditionAvailable]

example : respondentFactumTimely True True 60 := by
  simp [respondentFactumTimely]

example : ¬ specialRollAbandonmentAvailable True True True := by
  simp [specialRollAbandonmentAvailable]

example : returnableSecurityAmount 5000 0 = 5000 := rfl

example : ¬ financialSummonsAddresseeComplies
    .foreignPartnershipOrLegalPersonDoingBusinessInQuebec False True False := by
  simp [financialSummonsAddresseeComplies]

example : ¬ governmentInformationOrderAvailable True True True True True False True := by
  simp [governmentInformationOrderAvailable]

end QuebecLaw.PenalProcedure.FurtherAppealAndPayment
